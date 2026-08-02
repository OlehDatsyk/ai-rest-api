# INSTRUCTION.md - Complete Beginner's Guide to Running `ai-rest-api`

This guide assumes you have **never** used Python, Git, VS Code, a terminal, virtual environments, FastAPI, or APIs before. Follow every step in order - don't skip ahead, even if a step seems obvious.

By the end, you'll have this AI-powered REST API running on your own computer.

---

## Table of Contents

1. [What This Project Is](#1-what-this-project-is)
2. [Installing Python](#2-installing-python)
3. [Installing Git](#3-installing-git)
4. [Installing Visual Studio Code](#4-installing-visual-studio-code)
5. [Required VS Code Extensions](#5-required-vs-code-extensions)
6. [Opening the Project](#6-opening-the-project)
7. [Creating a Virtual Environment](#7-creating-a-virtual-environment)
8. [Activating the Virtual Environment](#8-activating-the-virtual-environment)
9. [Installing Dependencies](#9-installing-dependencies)
10. [Creating the .env File](#10-creating-the-env-file)
11. [Getting an OpenAI API Key](#11-getting-an-openai-api-key)
12. [Running the Application](#12-running-the-application)
13. [Testing the Application](#13-testing-the-application)
14. [Using Every Feature](#14-using-every-feature)
15. [Troubleshooting](#15-troubleshooting)
16. [FAQ](#16-faq)
17. [Common Mistakes](#17-common-mistakes)
18. [Security Recommendations](#18-security-recommendations)
19. [Next Learning Steps](#19-next-learning-steps)

---

## 1. What This Project Is

`ai-rest-api` is a **web server** - a program that runs on your computer (or a cloud server) and listens for requests over the internet, then sends back responses. This particular server is built with **FastAPI** (a popular Python framework) and offers AI-powered features like chat, translation, summarization, email writing, and code review, all powered by OpenAI's models.

You interact with it not by clicking buttons in an app, but by sending it structured requests (called **API calls**) - either through your browser, a tool like the built-in documentation page, or code.

---

## 2. Installing Python

Python is the programming language this project is written in. You need it installed before anything else will work.

### Windows

1. Go to [https://www.python.org/downloads/](https://www.python.org/downloads/) in your web browser.
2. Click the yellow **"Download Python 3.12.x"** button (make sure it's version 3.12 or newer - the project requires Python 3.12+).
3. Once downloaded, double-click the installer file (it will be in your Downloads folder).
4. **Important:** On the first installer screen, check the box at the bottom that says **"Add python.exe to PATH"** before clicking Install. This step is easy to miss and causes most beginner problems.
5. Click **"Install Now"** and wait for it to finish.
6. Click **"Close"** when done.

### macOS

1. Go to [https://www.python.org/downloads/](https://www.python.org/downloads/) in your web browser.
2. Click the button to download the macOS installer (version 3.12 or newer).
3. Open the downloaded `.pkg` file and follow the installer prompts (Continue -> Continue -> Agree -> Install).
4. Enter your Mac password if asked.

### Verify Python is installed

1. Open a terminal:
   - **Windows:** Press the Start key, type `cmd`, press Enter.
   - **macOS:** Press `Cmd + Space`, type `Terminal`, press Enter.
2. Type this and press Enter:
   ```
   python --version
   ```
   (On macOS, if that doesn't work, try `python3 --version`.)
3. You should see something like `Python 3.12.7`. If you see an error, see [Troubleshooting](#15-troubleshooting).

---

## 3. Installing Git

Git is a tool for downloading and managing code projects. You may already have this project as a folder/zip, but Git is still useful to have installed.

### Windows

1. Go to [https://git-scm.com/download/win](https://git-scm.com/download/win).
2. The download should start automatically. Run the installer.
3. Click "Next" through all the default options - the defaults are fine for beginners.
4. Click "Install", then "Finish".

### macOS

1. Open Terminal (see step 2 above).
2. Type:
   ```
   git --version
   ```
3. If Git isn't installed, macOS will prompt you to install the "Command Line Developer Tools." Click **Install** and wait for it to finish.

### Verify

In a terminal, type:
```
git --version
```
You should see something like `git version 2.43.0`.

---

## 4. Installing Visual Studio Code

Visual Studio Code (VS Code) is a free code editor - this is where you'll open and inspect the project files.

1. Go to [https://code.visualstudio.com/](https://code.visualstudio.com/).
2. Click the big **Download** button for your operating system.
3. Run the installer:
   - **Windows:** Accept the agreement, keep default options checked (especially "Add to PATH"), click Next through the installer, then Install.
   - **macOS:** Open the downloaded `.zip`, drag `Visual Studio Code.app` into your **Applications** folder.
4. Open VS Code once to confirm it launches.

---

## 5. Required VS Code Extensions

Extensions add extra features to VS Code. Install these:

1. Open VS Code.
2. Click the **Extensions** icon in the left sidebar (it looks like four small squares, one detached).
3. Search for and install each of these (click the blue "Install" button on each):
   - **Python** (by Microsoft) - adds Python language support, debugging, and environment detection.
   - **Pylance** (by Microsoft) - usually installs automatically with the Python extension; provides smarter code completion.
   - **autoDocstring** (optional but helpful) - not required, but useful if you want to explore adding documentation.

---

## 6. Opening the Project

1. Locate the project folder on your computer (the folder is named `ai-rest-api` and contains files like `main.py`, `README.md`, etc.).
2. Open VS Code.
3. Go to **File -> Open Folder...** (macOS: **File -> Open...**).
4. Select the `ai-rest-api` folder and click **Select Folder** (or **Open** on macOS).
5. You should now see the file list on the left side of VS Code, including `main.py`, `routers/`, `services/`, etc.
6. Open a terminal **inside VS Code**: go to **Terminal -> New Terminal** in the top menu. A terminal panel will open at the bottom, already pointed at your project folder - this saves you from having to navigate to it manually.

---

## 7. Creating a Virtual Environment

A **virtual environment** is an isolated, self-contained copy of Python just for this project, so the packages it needs don't conflict with anything else on your computer. Think of it as a clean, separate toolbox just for this project.

In the VS Code terminal (opened in the previous step), type:

**Windows:**
```
python -m venv venv
```

**macOS:**
```
python3 -m venv venv
```

This creates a new folder called `venv` inside your project. Nothing visible happens beyond that - this is expected. This step only needs to be done **once**.

---

## 8. Activating the Virtual Environment

Activating tells your terminal "use the Python inside `venv`, not the one installed system-wide." You need to do this **every time** you open a new terminal to work on this project.

**Windows (Command Prompt):**
```
venv\Scripts\activate
```

**Windows (PowerShell):**
```
venv\Scripts\Activate.ps1
```
> If PowerShell blocks this with a "running scripts is disabled" error, see [Troubleshooting](#15-troubleshooting).

**macOS:**
```
source venv/bin/activate
```

You'll know it worked because your terminal prompt will now start with `(venv)`, like:
```
(venv) C:\Users\you\ai-rest-api>
```

---

## 9. Installing Dependencies

"Dependencies" are the external packages (like FastAPI itself) this project needs to run. They're listed in `requirements.txt`. With your virtual environment **activated** (you should see `(venv)` in your prompt), run:

```
pip install -r requirements.txt
```

This will download and install everything the project needs. It may take a minute or two the first time. You'll see a lot of text scroll by - that's normal.

---

## 10. Creating the .env File

The `.env` file holds your personal configuration (like your OpenAI API key) and is kept separate from the code so you never accidentally share secrets publicly.

1. In VS Code's file list, find the file named `.env.example`.
2. Right-click it and choose **Copy**, then right-click the project folder and choose **Paste**.
3. Rename the copy from `.env copy` (or similar) to exactly `.env` (no extension after it).
   - Alternatively, in the terminal:
     - **Windows:** `copy .env.example .env`
     - **macOS:** `cp .env.example .env`
4. Open the new `.env` file by clicking it in VS Code.

You'll see settings like:
```
OPENAI_API_KEY=sk-your-openai-api-key-here
API_KEY=change-this-to-a-strong-random-value
JWT_SECRET_KEY=change-this-to-a-long-random-secret
```

You need to replace the placeholder values, especially `OPENAI_API_KEY`. See the next section.

---

## 11. Getting an OpenAI API Key

This project calls OpenAI's models to power its AI features, so you need your own API key from OpenAI.

1. Go to [https://platform.openai.com/api-keys](https://platform.openai.com/api-keys).
2. Sign up or log in.
3. Click **"Create new secret key"**.
4. Give it a name (e.g., "ai-rest-api-local") and click Create.
5. **Copy the key immediately** - it starts with `sk-` and OpenAI will only show it to you once.
6. Open your `.env` file in VS Code and replace:
   ```
   OPENAI_API_KEY=sk-your-openai-api-key-here
   ```
   with your real key, e.g.:
   ```
   OPENAI_API_KEY=sk-abc123...yourrealkey
   ```
7. While you're in there, also replace:
   ```
   API_KEY=change-this-to-a-strong-random-value
   JWT_SECRET_KEY=change-this-to-a-long-random-secret
   ```
   with any random strings of your choosing (these protect your API's endpoints - think of them as passwords). A simple way to make one up: mash your keyboard for 20+ random characters, or use a password generator.
8. Save the file (`Ctrl+S` / `Cmd+S`).

> **Note:** OpenAI API usage costs money based on how much you use it (though new accounts often get free trial credit). Check [openai.com/pricing](https://openai.com/api/pricing/) for current rates.

---

## 12. Running the Application

With your virtual environment activated (`(venv)` visible in your terminal) and your `.env` file configured, run:

```
uvicorn main:app --reload
```

You should see output like:
```
INFO:     Uvicorn running on http://0.0.0.0:8000 (Press CTRL+C to quit)
INFO:     Started reloader process
```

The server is now running! Open your web browser and go to:

```
http://localhost:8000/docs
```

You should see an interactive documentation page (Swagger UI) listing every endpoint the API offers.

To stop the server, click into the terminal and press `Ctrl + C`.

> Alternatively, on Windows or macOS, you can simply double-click **`Start App.bat`** (Windows) or **`Start App (Mac).command`** (macOS) after completing the setup above once - see the included startup scripts, which automate steps 7-12 for you on future runs.

---

## 13. Testing the Application

The easiest way to confirm everything works:

1. With the server running, go to `http://localhost:8000/docs` in your browser.
2. Find the **`GET /health`** endpoint, click it, then click **"Try it out"**, then **"Execute"**.
3. You should get a `200` response with `"status": "ok"`.

To run the project's automated test suite (checks that the code behaves correctly):

1. Make sure your virtual environment is activated.
2. Run:
   ```
   pytest
   ```
3. You should see a series of green `PASSED` results. These tests don't require a real OpenAI key - they use fake, simulated AI responses so they run fast and free.

---

## 14. Using Every Feature

All endpoints are documented interactively at `http://localhost:8000/docs`. Here's what each one does:

| Endpoint | What it does |
|---|---|
| `GET /` | Basic welcome message. |
| `GET /health` | Checks if the server and database are working. No login required. |
| `GET /version` | Shows the app name and version number. |
| `POST /chat` | Send a message and get an AI reply. Supports multi-turn conversations via `conversation_id`, and live streaming via `stream: true`. |
| `POST /translate` | Translates text from one language to another. |
| `POST /summarize` | Shortens a block of text into a summary (short, medium, or long). |
| `POST /email` | Generates a professional email from bullet points and a tone. |
| `POST /code/explain` | Explains what a code snippet does in plain English. |
| `POST /code/review` | Reviews code and returns a list of issues with severity ratings. |
| `POST /code/refactor` | Rewrites code to be cleaner while keeping its behavior the same. |
| `POST /prompt/improve` | Improves a prompt you'd send to an AI model. |
| `POST /prompt/optimize` | Optimizes a prompt for a specific goal (e.g. brevity). |
| `POST /prompt/evaluate` | Scores a prompt's quality and suggests improvements. |

### How to try a protected endpoint (e.g., `/chat`)

Most endpoints (everything except `/`, `/health`, `/version`) require authentication:

1. On the `/docs` page, click the green **"Authorize"** button near the top right.
2. Under `APIKeyHeader`, enter the value you set for `API_KEY` in your `.env` file.
3. Click **Authorize**, then **Close**.
4. Now expand `POST /chat`, click **"Try it out"**, edit the example JSON body (e.g., change `"message"` to something you want to ask), and click **Execute**.
5. Scroll down to see the AI's response.

---

## 15. Troubleshooting

**"python is not recognized as an internal or external command" (Windows)**
Python wasn't added to PATH during installation. Reinstall Python and make sure to check "Add python.exe to PATH" on the first installer screen.

**"command not found: python" (macOS)**
Use `python3` instead of `python` for all commands on macOS.

**PowerShell says "running scripts is disabled on this system"**
Open PowerShell as Administrator and run:
```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```
Then try activating the virtual environment again.

**"ModuleNotFoundError: No module named 'fastapi'" (or similar)**
Your virtual environment isn't activated, or dependencies weren't installed. Repeat [Step 8](#8-activating-the-virtual-environment) then [Step 9](#9-installing-dependencies).

**Server starts but every AI endpoint returns a 502 error**
Your `OPENAI_API_KEY` in `.env` is missing, invalid, or has no remaining credit. Double-check it on [platform.openai.com](https://platform.openai.com/api-keys).

**"401 Unauthorized" when calling `/chat` or other AI endpoints**
You haven't clicked "Authorize" on the `/docs` page, or the key you entered doesn't match `API_KEY` in your `.env` file exactly.

**Port 8000 is already in use**
Another program (or a previous run of this server) is using port 8000. Either close it, or run on a different port:
```
uvicorn main:app --reload --port 8001
```

**Changes to `.env` don't seem to take effect**
Stop the server (`Ctrl+C`) and start it again - environment variables are only read at startup.

---

## 16. FAQ

**Do I need to pay for anything?**
VS Code, Python, and Git are all free. OpenAI API usage is paid per use (new accounts often get some free trial credit), so check your usage on OpenAI's dashboard.

**Can I use this without an OpenAI key?**
The `/`, `/health`, and `/version` endpoints work without one. Every AI feature (`/chat`, `/translate`, etc.) requires a valid `OPENAI_API_KEY`.

**Where is my conversation history stored?**
In a local SQLite database file (`ai_rest_api.db`) created automatically in your project folder the first time you run the app.

**Can other people on the internet access my local server?**
Not by default - `http://localhost:8000` is only reachable from your own computer. Deploying it so others can reach it (e.g., via Docker to a cloud provider) is a separate, more advanced step described in `README.md`.

**What Python version do I need?**
Python 3.12 or newer.

---

## 17. Common Mistakes

- **Forgetting to activate the virtual environment** before running `pip install` or `uvicorn` - you'll know it's not activated if your terminal prompt doesn't start with `(venv)`.
- **Editing `.env.example` instead of `.env`** - your changes won't be picked up because the app reads from `.env`, not the example file.
- **Leaving placeholder values in `.env`** (like `sk-your-openai-api-key-here`) and wondering why AI endpoints fail.
- **Committing the `.env` file to Git** - never do this, since it contains your private API key. The included `.gitignore` already prevents this by default, but always double-check before pushing to GitHub.
- **Closing the terminal and expecting the server to keep running** - closing the terminal window stops the server.

---

## 18. Security Recommendations

- Never share your `.env` file, your OpenAI API key, or your `JWT_SECRET_KEY`/`API_KEY` values with anyone or commit them to a public repository.
- Always set unique, random values for `API_KEY` and `JWT_SECRET_KEY` in `.env` - don't leave the example placeholders in place, even for local testing.
- If you ever suspect your OpenAI API key has been exposed, revoke it immediately at [platform.openai.com/api-keys](https://platform.openai.com/api-keys) and generate a new one.
- Before deploying this publicly (outside your own computer), review `PROJECT_REVIEW.md` for security-related findings, particularly around default configuration values and CORS settings.

---

## 19. Next Learning Steps

Once you're comfortable running the project, here are good next things to learn:

1. **Python basics** - if you haven't programmed in Python before, sites like [python.org's official tutorial](https://docs.python.org/3/tutorial/) are a solid start.
2. **FastAPI's own tutorial** - [https://fastapi.tiangolo.com/tutorial/](https://fastapi.tiangolo.com/tutorial/) walks through exactly the concepts used in this project (routers, dependencies, Pydantic models).
3. **Git basics** - learn `git add`, `git commit`, and `git push` so you can save your own changes and eventually publish the project to GitHub.
4. **HTTP & REST APIs** - understanding what GET/POST requests and status codes (200, 401, 404, 500) mean will make this project (and most modern software) much clearer.
5. **Docker** - this project includes a `Dockerfile` and `docker-compose.yml` for running it in a fully isolated container with a real PostgreSQL database, which is worth exploring once you're comfortable with the basics above.

You're all set - happy building!
