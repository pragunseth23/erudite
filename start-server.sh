#!/bin/bash
# Simple script to start a local server

echo "Starting local server..."
echo ""

# Check if Python 3 is available
if command -v python3 &> /dev/null; then
    echo "Using Python 3 server..."
    python3 server.py
# Check if Node.js is available
elif command -v node &> /dev/null; then
    echo "Using Node.js server..."
    node server.js
# Fallback to Python 2
elif command -v python &> /dev/null; then
    echo "Using Python server..."
    python -m SimpleHTTPServer 8000
else
    echo "Error: Neither Python nor Node.js found!"
    echo "Please install Python 3 or Node.js to run the server."
    exit 1
fi

