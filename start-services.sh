#!/bin/bash

# Todo App Startup Script
# This script starts all services needed for the todo app

echo "🚀 Starting Todo App Services..."

# Start Supabase
echo "📊 Starting Supabase..."
cd /home/xubuntu/my-project-supabase-final/new-Supabase-Js-APP
supabase start

# Wait for Supabase to be ready
sleep 10

# Start Backend (Node.js)
echo "🔧 Starting Backend API..."
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 20
cd /home/xubuntu/my-project-supabase-final/new-Supabase-Js-APP
nohup npm start > backend.log 2>&1 &
BACKEND_PID=$!
echo "Backend started with PID: $BACKEND_PID"

# Start Frontend (Python)
echo "🌐 Starting Frontend..."
cd /home/xubuntu/my-project-supabase-final/new-Supabase-Js-APP
nohup python3 -m http.server 3002 > frontend.log 2>&1 &
FRONTEND_PID=$!
echo "Frontend started with PID: $FRONTEND_PID"

# Start Grafana (if not running)
if ! docker ps | grep -q grafana; then
    echo "📈 Starting Grafana..."
    docker start grafana 2>/dev/null || docker run -d --name grafana --restart unless-stopped -p 3003:3000 -e "GF_SECURITY_ADMIN_PASSWORD=admin123" grafana/grafana:latest
fi

echo "✅ All services started!"
echo "📱 Todo App: http://localhost:3002"
echo "🔧 Backend API: http://localhost:3001"
echo "📊 Supabase Studio: http://127.0.0.1:54323"
echo "📈 Grafana: http://localhost:3003 (admin/admin123)"
echo ""
echo "📋 Service PIDs:"
echo "Backend: $BACKEND_PID"
echo "Frontend: $FRONTEND_PID"
