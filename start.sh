#!/bin/bash
set -e

# RSSHub sur le port interne 1200
export PORT=1200
cd /app
npm run start &
sleep 8

# MCP sur le port web Render (8080 par défaut)
cd /mcp
export PORT=8080
exec uv run x_mcp.py
