@echo off
REM ======================================================================
REM  Start App.bat
REM  Beginner-friendly startup script for ai-rest-api (Windows)
REM
REM  What this does, step by step:
REM    1. Checks Python is installed
REM    2. Creates a virtual environment (venv) if it doesn't exist yet
REM    3. Activates the virtual environment
REM    4. Installs/updates dependencies from requirements.txt
REM    5. Checks for a .env file and creates one from .env.example if missing
REM    6. Starts the API server
REM
REM  Just double-click this file to run it. If something goes wrong, this
REM  window will stay open so you can read the error message.
REM ======================================================================

title ai-rest-api - Startup
cd /d "%~dp0"

echo =========================================================
echo  ai-rest-api - Startup Script (Was made by Oleh Datsyk)
echo =========================================================
echo.

REM ----------------------------------------------------------------
REM Step 1: Verify Python is installed
REM ----------------------------------------------------------------
echo [1/6] Checking for Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo [ERROR] Python was not found on this computer, or it is not
    echo         added to your PATH.
    echo.
    echo         Please install Python 3.12 or newer from:
    echo             https://www.python.org/downloads/
    echo.
    echo         IMPORTANT: During installation, check the box that says
    echo         "Add python.exe to PATH" before clicking Install.
    echo.
    echo         See INSTRUCTION.md for full step-by-step instructions.
    echo.
    pause
    exit /b 1
)
for /f "tokens=*" %%v in ('python --version') do echo       Found: %%v
echo.

REM ----------------------------------------------------------------
REM Step 2: Create virtual environment if it doesn't exist
REM ----------------------------------------------------------------
echo [2/6] Checking for virtual environment...
if not exist "venv\Scripts\activate.bat" (
    echo       No virtual environment found. Creating one now...
    python -m venv venv
    if errorlevel 1 (
        echo.
        echo [ERROR] Failed to create the virtual environment.
        echo         See INSTRUCTION.md -^> Troubleshooting for help.
        echo.
        pause
        exit /b 1
    )
    echo       Virtual environment created successfully.
) else (
    echo       Virtual environment already exists.
)
echo.

REM ----------------------------------------------------------------
REM Step 3: Activate the virtual environment
REM ----------------------------------------------------------------
echo [3/6] Activating virtual environment...
call "venv\Scripts\activate.bat"
if errorlevel 1 (
    echo.
    echo [ERROR] Failed to activate the virtual environment.
    echo.
    pause
    exit /b 1
)
echo       Activated.
echo.

REM ----------------------------------------------------------------
REM Step 4: Install / update dependencies
REM ----------------------------------------------------------------
echo [4/6] Installing dependencies from requirements.txt...
echo       (This may take a minute the first time. Please wait...)
python -m pip install --upgrade pip >nul 2>&1
pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo [ERROR] Failed to install dependencies.
    echo         Check your internet connection and try again.
    echo         See INSTRUCTION.md -^> Troubleshooting for help.
    echo.
    pause
    exit /b 1
)
echo       Dependencies installed successfully.
echo.

REM ----------------------------------------------------------------
REM Step 5: Verify .env file exists
REM ----------------------------------------------------------------
echo [5/6] Checking for .env configuration file...
if not exist ".env" (
    if exist ".env.example" (
        echo       No .env file found. Creating one from .env.example...
        copy /y ".env.example" ".env" >nul
        echo.
        echo [ACTION REQUIRED] A new .env file was created for you.
        echo         Please open it and set your OPENAI_API_KEY, API_KEY,
        echo         and JWT_SECRET_KEY values before using AI features.
        echo         See INSTRUCTION.md -^> "Creating the .env File" for help.
        echo.
        echo         Opening .env now for you to edit...
        notepad ".env"
    ) else (
        echo.
        echo [ERROR] Neither .env nor .env.example was found.
        echo         Cannot continue without configuration.
        echo.
        pause
        exit /b 1
    )
) else (
    echo       .env file found.
)
echo.

REM ----------------------------------------------------------------
REM Step 6: Launch the application
REM ----------------------------------------------------------------
echo [6/6] Starting the API server...
echo ==========================================================
echo  Once started, open your browser to:
echo      http://localhost:8000/docs
echo.
echo  Press CTRL+C in this window to stop the server.
echo ==========================================================
echo.

uvicorn main:app --reload

REM ----------------------------------------------------------------
REM If uvicorn exits with an error, keep the window open so the
REM user can read what went wrong instead of it disappearing.
REM ----------------------------------------------------------------
if errorlevel 1 (
    echo.
    echo ==========================================================
    echo  [ERROR] The application stopped unexpectedly.
    echo  Scroll up to read the error message above.
    echo  See INSTRUCTION.md -^> Troubleshooting for common fixes.
    echo ==========================================================
    echo.
    pause
) else (
    echo.
    echo Server stopped.
    pause
)
