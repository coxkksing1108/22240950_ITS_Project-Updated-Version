#!/bin/bash
# Double-click this file on macOS to start the AdGenius website.

cd "$(dirname "$0")"

echo "=================================================="
echo "  Starting AdGenius server..."
echo "=================================================="

# Start the Ruby server in the background
ruby server.rb &
SERVER_PID=$!

# Give the server a moment to start
sleep 1

# Open the site in the default browser
open "http://localhost:8080"

echo ""
echo "  Your website is running at:"
echo "  http://localhost:8080"
echo ""
echo "  Press Return in this window to stop the server."
echo "=================================================="
read -r

# Shut down the server when the user presses Return
kill $SERVER_PID 2>/dev/null
wait $SERVER_PID 2>/dev/null

echo "Server stopped."
