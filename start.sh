#!/bin/bash
# Starts the backend API server and the frontend dev server.
# The frontend dev server is the exposed port and proxies /api and /media to the backend.

set -e
cd "$(dirname "$0")"

# Start backend server in background
cd server
node src/index.js &
BACKEND_PID=$!

# Start frontend server (this will be the exposed port)
cd ../client
npm run dev &
FRONTEND_PID=$!

# Cleanup on exit
trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null" EXIT

wait
