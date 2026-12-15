#!/bin/bash
set -e

# Port expose par Render (fourni via PORT, defaut 10000) : le MCP doit ecouter dessus
RENDER_PORT="${PORT:-10000}"

# RSSHub en interne sur 1201
export PORT=1201
cd /app
npm run start &
sleep 8

# MCP sur le port Render
cd /mcp
export PORT="$RENDER_PORT"
export RSSHUB_URL=http://127.0.0.1:1201
exec uv run x_mcp.py
