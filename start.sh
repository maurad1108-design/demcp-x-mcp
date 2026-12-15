#!/bin/bash
set -e

# RSSHub en interne sur 1201 (Render expose le port 1200 vers le MCP)
export PORT=1201
cd /app
npm run start &
sleep 8

# MCP sur le port expose par Render (1200)
cd /mcp
export PORT=1200
export RSSHUB_URL=http://127.0.0.1:1201
exec uv run x_mcp.py
