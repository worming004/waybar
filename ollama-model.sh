#!/bin/bash

# Fetch the current active model name
MODEL_NAME=$(ollama list | awk 'NR==2 {print $1}')

# Output the model name for Waybar
if [ -n "$MODEL_NAME" ]; then
echo "$MODEL_NAME"
else
echo "No model"
fi
