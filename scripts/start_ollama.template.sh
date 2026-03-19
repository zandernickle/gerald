#!/bin/bash
pkill ollama 2>/dev/null
sleep 1
OLLAMA_HOST=127.0.0.1:11434 OLLAMA_CONTEXT_LENGTH=8192 ollama serve &
echo "Ollama started"
