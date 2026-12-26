"""AIService through the real OpenAI SDK, HTTP served by a mock transport.

The endpoint tests replace AIService with a mock, so these are the tests
that notice when the pinned SDK and the Responses API calls disagree.
"""

import json
from typing import Any

import httpx
from openai import AsyncOpenAI

from services.ai_service import AIService


def _response(output: list[dict[str, Any]]) -> dict[str, Any]:
    return {
        "id": "resp_1",
        "object": "response",
        "created_at": 0,
        "status": "completed",
        "model": "gpt-4o-mini",
        "output": output,
        "parallel_tool_calls": True,
        "tool_choice": "auto",
        "tools": [],
        "usage": {
            "input_tokens": 5,
            "input_tokens_details": {"cached_tokens": 0},
            "output_tokens": 3,
            "output_tokens_details": {"reasoning_tokens": 0},
            "total_tokens": 8,
        },
    }


def _message(text: str) -> dict[str, Any]:
    return {
        "type": "message",
        "id": "msg_1",
        "status": "completed",
        "role": "assistant",
        "content": [{"type": "output_text", "text": text, "annotations": []}],
    }


def _sse(text: str) -> bytes:
    final = _response([_message(text)])
    events = [
        {"type": "response.created", "response": dict(final, status="in_progress", output=[])},
        {"type": "response.output_item.added", "output_index": 0,
         "item": dict(_message(""), status="in_progress", content=[])},
        {"type": "response.content_part.added", "item_id": "msg_1", "output_index": 0,
         "content_index": 0, "part": {"type": "output_text", "text": "", "annotations": []}},
    ]
    for piece in (text[:3], text[3:]):
        events.append({"type": "response.output_text.delta", "item_id": "msg_1", "output_index": 0,
                       "content_index": 0, "delta": piece, "logprobs": []})
    events += [
        {"type": "response.output_text.done", "item_id": "msg_1", "output_index": 0,
         "content_index": 0, "text": text, "logprobs": []},
        {"type": "response.content_part.done", "item_id": "msg_1", "output_index": 0,
         "content_index": 0, "part": {"type": "output_text", "text": text, "annotations": []}},
        {"type": "response.output_item.done", "output_index": 0, "item": _message(text)},
        {"type": "response.completed", "response": final},
    ]
    return "".join(
        f"event: {e['type']}\ndata: {json.dumps(dict(e, sequence_number=i))}\n\n"
        for i, e in enumerate(events)
    ).encode()


def _service(handler) -> AIService:
    service = AIService()
    service._client = AsyncOpenAI(  # swap in the mock transport
        api_key="sk-test",
        http_client=httpx.AsyncClient(transport=httpx.MockTransport(handler)),
        max_retries=0,
    )
    return service


async def test_generate_text_returns_text_id_and_usage():
    requests: list[httpx.Request] = []

    def handler(request: httpx.Request) -> httpx.Response:
        requests.append(request)
        return httpx.Response(200, json=_response([_message("Hello!")]))

    result = await _service(handler).generate_text("Hi", system_prompt="Be nice.")

    assert result["text"] == "Hello!"
    assert result["response_id"] == "resp_1"
    assert result["usage"]["total_tokens"] == 8
    assert requests[0].url.path == "/v1/responses"
    assert json.loads(requests[0].content)["input"][0] == {"role": "system", "content": "Be nice."}


async def test_generate_structured_sends_json_schema_and_parses_output():
    schema = {"type": "object", "properties": {"summary": {"type": "string"}},
              "required": ["summary"], "additionalProperties": False}
    bodies: list[dict[str, Any]] = []

    def handler(request: httpx.Request) -> httpx.Response:
        bodies.append(json.loads(request.content))
        return httpx.Response(200, json=_response([_message('{"summary": "Short."}')]))

    result = await _service(handler).generate_structured("Summarize", schema, schema_name="summary")

    assert result == {"summary": "Short."}
    assert bodies[0]["text"]["format"] == {"type": "json_schema", "name": "summary",
                                           "schema": schema, "strict": True}


async def test_stream_text_yields_deltas():
    def handler(request: httpx.Request) -> httpx.Response:
        assert json.loads(request.content)["stream"] is True
        return httpx.Response(200, content=_sse("Hello there"),
                              headers={"content-type": "text/event-stream"})

    chunks = [chunk async for chunk in _service(handler).stream_text("Hi")]

    assert chunks == ["Hel", "lo there"]


async def test_call_with_tools_returns_function_calls():
    def handler(request: httpx.Request) -> httpx.Response:
        return httpx.Response(200, json=_response([{
            "type": "function_call", "id": "fc_1", "call_id": "call_1", "name": "get_weather",
            "arguments": '{"city": "Lviv"}', "status": "completed",
        }]))

    tools = [{"type": "function", "name": "get_weather", "description": "Weather",
              "parameters": {"type": "object", "properties": {"city": {"type": "string"}}}}]
    result = await _service(handler).call_with_tools("Weather in Lviv?", tools)

    assert result["type"] == "tool_calls"
    assert result["tool_calls"] == [{"id": "fc_1", "name": "get_weather", "arguments": {"city": "Lviv"}}]
