#!/bin/bash

# FarmSense Prototype Launcher
# This script starts ngrok tunnels for frontend and backend

echo "🌾 FarmSense Prototype Launcher"
echo "================================"
echo ""

# Check if ngrok is installed
if ! command -v ngrok &> /dev/null; then
    echo "❌ ngrok is not installed."
    echo ""
    echo "Install it with:"
    echo "  brew install ngrok/ngrok/ngrok"
    echo ""
    echo "Or download from: https://ngrok.com/download"
    echo ""
    echo "Alternative: Use localtunnel (npm install -g localtunnel)"
    exit 1
fi

# Check if servers are running
if ! lsof -ti:8000 > /dev/null; then
    echo "⚠️  Django backend is not running on port 8000"
    echo "   Start it with: cd backend && source venv/bin/activate && python manage.py runserver"
    echo ""
fi

if ! lsof -ti:5173 > /dev/null; then
    echo "⚠️  Frontend is not running on port 5173"
    echo "   Start it with: cd frontend && npm run dev"
    echo ""
fi

echo "Starting ngrok tunnels..."
echo ""

# Start backend tunnel
echo "🔗 Starting backend tunnel (port 8000)..."
ngrok http 8000 --log=stdout > /tmp/ngrok_backend.log 2>&1 &
BACKEND_PID=$!
sleep 3

# Start frontend tunnel
echo "🔗 Starting frontend tunnel (port 5173)..."
ngrok http 5173 --log=stdout > /tmp/ngrok_frontend.log 2>&1 &
FRONTEND_PID=$!
sleep 3

# Get URLs
BACKEND_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o 'https://[^"]*\.ngrok[^"]*' | head -1)
FRONTEND_URL=$(curl -s http://localhost:4041/api/tunnels | grep -o 'https://[^"]*\.ngrok[^"]*' | head -1)

if [ -z "$BACKEND_URL" ]; then
    BACKEND_URL=$(curl -s http://localhost:4040/api/tunnels 2>/dev/null | python3 -c "import sys, json; data=json.load(sys.stdin); print(data['tunnels'][0]['public_url'] if data.get('tunnels') else '')" 2>/dev/null)
fi

if [ -z "$FRONTEND_URL" ]; then
    FRONTEND_URL=$(curl -s http://localhost:4041/api/tunnels 2>/dev/null | python3 -c "import sys, json; data=json.load(sys.stdin); print(data['tunnels'][0]['public_url'] if data.get('tunnels') else '')" 2>/dev/null)
fi

echo ""
echo "✅ Prototype Links:"
echo "==================="
echo ""
echo "🌐 Frontend: $FRONTEND_URL"
echo "🔧 Backend API: $BACKEND_URL"
echo ""
echo "📝 Share these links with testers!"
echo ""
echo "⚠️  Note: Update frontend API URL to: $BACKEND_URL"
echo ""
echo "Press Ctrl+C to stop tunnels"
echo ""

# Wait for user interrupt
trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT TERM
wait

