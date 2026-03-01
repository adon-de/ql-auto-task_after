#!/usr/bin/env bash

SCRIPT_PATH="$1"

if ! command -v python3 &> /dev/null; then
    if [ -f /etc/alpine-release ]; then
        apk add --no-cache python3
    fi
fi

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PYTHON_SCRIPT="$DIR/task_after.py"

if [ ! -f "$PYTHON_SCRIPT" ]; then
    PYTHON_SCRIPT="/ql/data/scripts/task_after.py"
fi

if [ ! -f "$PYTHON_SCRIPT" ]; then
    PYTHON_SCRIPT="scripts/task_after.py"
fi

if [ -f "$PYTHON_SCRIPT" ]; then
    python3 "$PYTHON_SCRIPT" "$SCRIPT_PATH" > /dev/null 2>&1
else
    echo "Error: Python script not found at $PYTHON_SCRIPT"
fi

