#!/bin/bash
# Run this script to start the AdGenius website locally.
# Usage: ./start.sh

cd "$(dirname "$0")"

PORT="${PORT:-8080}"

echo "=================================================="
echo "  Starting AdGenius server..."
echo "=================================================="

# Check for Ruby
if command -v ruby >/dev/null 2>&1; then
    ruby server.rb &
    SERVER_PID=$!
else
    echo "Error: Ruby is required to run the local server."
    echo "Please install Ruby or use another static file server."
    exit 1
fi

sleep 1

# Try to open the browser (macOS, Linux, WSL)
if command -v open >/dev/null 2>&1; then
    open "http://localhost:${PORT}"
elif command -v xdg-open >/dev/null 2>&1; then
    xdg-open "http://localhost:${PORT}"
else
    echo "  Open http://localhost:${PORT} in your browser."
fi

echo ""
echo "  Your website is running at:"
echo "  http://localhost:${PORT}"
echo ""
echo "  Press Ctrl+C or Return to stop the server."
echo "=================================================="
read -r

kill $SERVER_PID 2>/dev/null
wait $SERVER_PID 2>/dev/null

echo "Server stopped."
