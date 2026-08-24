#!/bin/bash
# ======================================================================
#  Start App (Mac).command
#  Beginner-friendly startup script for ai-rest-api (macOS)
#
#  What this does, step by step:
#    1. Checks Python is installed
#    2. Creates a virtual environment (venv) if it doesn't exist yet
#    3. Activates the virtual environment
#    4. Installs/updates dependencies from requirements.txt
#    5. Checks for a .env file and creates one from .env.example if missing
#    6. Starts the API server
#
#  Just double-click this file (in Finder) to run it. If double-clicking
#  doesn't work the first time, see INSTRUCTION.md -> Troubleshooting for
#  how to grant it permission to run.
# ======================================================================

# Move into the folder this script lives in, so it works no matter
# where the project folder is located on your computer.
cd "$(dirname "$0")"

# Keep the Terminal window open even if something goes wrong, so the
# user can read the error message.
trap 'echo ""; echo "=========================================================="; echo " The window will stay open so you can read any messages above."; echo " Press Enter to close this window."; echo "=========================================================="; read' EXIT

echo "========================================================="
echo " ai-rest-api - Startup Script (Was made by Oleh Datsyk)"
echo "========================================================="
echo ""

# ----------------------------------------------------------------
# Step 1: Verify Python is installed
# ----------------------------------------------------------------
echo "[1/6] Checking for Python..."

PYTHON_CMD=""
if command -v python3 >/dev/null 2>&1; then
    PYTHON_CMD="python3"
elif command -v python >/dev/null 2>&1; then
    PYTHON_CMD="python"
fi

if [ -z "$PYTHON_CMD" ]; then
    echo ""
    echo "[ERROR] Python was not found on this computer."
    echo ""
    echo "        Please install Python 3.12 or newer from:"
    echo "            https://www.python.org/downloads/"
    echo ""
    echo "        See INSTRUCTION.md for full step-by-step instructions."
    echo ""
    exit 1
fi

echo "      Found: $($PYTHON_CMD --version)"
echo ""

# ----------------------------------------------------------------
# Step 2: Create virtual environment if it doesn't exist
# ----------------------------------------------------------------
echo "[2/6] Checking for virtual environment..."
if [ ! -f "venv/bin/activate" ]; then
    echo "      No virtual environment found. Creating one now..."
    "$PYTHON_CMD" -m venv venv
    if [ $? -ne 0 ]; then
        echo ""
        echo "[ERROR] Failed to create the virtual environment."
        echo "        See INSTRUCTION.md -> Troubleshooting for help."
        echo ""
        exit 1
    fi
    echo "      Virtual environment created successfully."
else
    echo "      Virtual environment already exists."
fi
echo ""

# ----------------------------------------------------------------
# Step 3: Activate the virtual environment
# ----------------------------------------------------------------
echo "[3/6] Activating virtual environment..."
source "venv/bin/activate"
if [ $? -ne 0 ]; then
    echo ""
    echo "[ERROR] Failed to activate the virtual environment."
    echo ""
    exit 1
fi
echo "      Activated."
echo ""

# ----------------------------------------------------------------
# Step 4: Install / update dependencies
# ----------------------------------------------------------------
echo "[4/6] Installing dependencies from requirements.txt..."
echo "      (This may take a minute the first time. Please wait...)"
pip install --upgrade pip >/dev/null 2>&1
pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo ""
    echo "[ERROR] Failed to install dependencies."
    echo "        Check your internet connection and try again."
    echo "        See INSTRUCTION.md -> Troubleshooting for help."
    echo ""
    exit 1
fi
echo "      Dependencies installed successfully."
echo ""

# ----------------------------------------------------------------
# Step 5: Verify .env file exists
# ----------------------------------------------------------------
echo "[5/6] Checking for .env configuration file..."
if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        echo "      No .env file found. Creating one from .env.example..."
        cp ".env.example" ".env"
        echo ""
        echo "[ACTION REQUIRED] A new .env file was created for you."
        echo "        Please open it and set your OPENAI_API_KEY, API_KEY,"
        echo "        and JWT_SECRET_KEY values before using AI features."
        echo "        See INSTRUCTION.md -> \"Creating the .env File\" for help."
        echo ""
        echo "        Opening .env now for you to edit..."
        open -e ".env" 2>/dev/null || open ".env" 2>/dev/null
    else
        echo ""
        echo "[ERROR] Neither .env nor .env.example was found."
        echo "        Cannot continue without configuration."
        echo ""
        exit 1
    fi
else
    echo "      .env file found."
fi
echo ""

# ----------------------------------------------------------------
# Step 6: Launch the application
# ----------------------------------------------------------------
echo "[6/6] Starting the API server..."
echo "=========================================================="
echo " Once started, open your browser to:"
echo "     http://localhost:8000/docs"
echo ""
echo " Press CTRL+C in this window to stop the server."
echo "=========================================================="
echo ""

uvicorn main:app --reload

if [ $? -ne 0 ]; then
    echo ""
    echo "=========================================================="
    echo " [ERROR] The application stopped unexpectedly."
    echo " Scroll up to read the error message above."
    echo " See INSTRUCTION.md -> Troubleshooting for common fixes."
    echo "=========================================================="
else
    echo ""
    echo "Server stopped."
fi
