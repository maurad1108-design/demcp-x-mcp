FROM diygod/rsshub:latest

# Python pour le serveur MCP (même patron que demcp-crypto-news)
RUN set -ex && \
    apt-get update && \
    apt-get install -yq --no-install-recommends python3 python3-venv curl dumb-init && \
    curl -LsSf https://astral.sh/uv/install.sh | sh && \
    rm -rf /var/lib/apt/lists/*

ENV PATH="/root/.local/bin:$PATH"

WORKDIR /mcp
COPY pyproject.toml .
COPY x_mcp.py .
RUN uv venv && uv pip install -e .

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 10000

# Render route le PORT env (defaut 10000) vers le MCP ; RSSHub reste interne sur 1201
CMD ["/start.sh"]
