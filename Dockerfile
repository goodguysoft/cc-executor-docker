FROM node:24-slim

RUN npm install -g @anthropic-ai/claude-code @openai/codex && \
    apt-get update && \
    apt-get install -y --no-install-recommends python3 python3-pil ca-certificates && \
    update-ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/.claude/users /root/.codex/users && \
    ln -sf /root/.claude/.claude.json /root/.claude.json

WORKDIR /app
COPY server.py .
RUN mkdir -p /app/workdir

EXPOSE 9100
CMD ["python3", "server.py"]
