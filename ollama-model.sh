#!/bin/bash

# Fetch the current Ollama model name
MODEL_NAME=$(ollama ps 2>/dev/null | awk 'NR>1 {print $1; exit}')

# Output the model name for Waybar
if [ -n "$MODEL_NAME" ]; then
echo "$MODEL_NAME"
else
echo "No model"
fi
