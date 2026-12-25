"""Tests for settings that guard security-sensitive defaults."""

import warnings

import pytest

from config import Settings


@pytest.mark.parametrize(
    "placeholder",
    ["", "change-me-in-production", "change-this-to-a-long-random-secret"],
)
def test_placeholder_jwt_secret_is_replaced_with_random_secret(placeholder):
    with pytest.warns(RuntimeWarning, match="JWT_SECRET_KEY"):
        first = Settings(_env_file=None, JWT_SECRET_KEY=placeholder)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", RuntimeWarning)
        second = Settings(_env_file=None, JWT_SECRET_KEY=placeholder)

    assert first.JWT_SECRET_KEY != placeholder
    assert len(first.JWT_SECRET_KEY) >= 32
    assert first.JWT_SECRET_KEY != second.JWT_SECRET_KEY


def test_default_jwt_secret_is_not_the_public_placeholder(monkeypatch):
    monkeypatch.delenv("JWT_SECRET_KEY", raising=False)
    with pytest.warns(RuntimeWarning):
        settings = Settings(_env_file=None)
    assert settings.JWT_SECRET_KEY != "change-me-in-production"


def test_configured_jwt_secret_is_kept():
    secret = "a-real-secret-that-is-long-enough-for-hs256"
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        assert Settings(_env_file=None, JWT_SECRET_KEY=secret).JWT_SECRET_KEY == secret


def test_placeholder_api_key_disables_api_key_auth():
    with pytest.warns(RuntimeWarning, match="API_KEY"):
        settings = Settings(_env_file=None, API_KEY="change-this-to-a-strong-random-value")
    assert settings.API_KEY == ""


def test_configured_api_key_is_kept():
    with warnings.catch_warnings():
        warnings.simplefilter("error", RuntimeWarning)
        settings = Settings(
            _env_file=None,
            API_KEY="k-real-key",
            JWT_SECRET_KEY="a-real-secret-that-is-long-enough-for-hs256",
        )
    assert settings.API_KEY == "k-real-key"
