#!/bin/bash

# Get the first NVIDIA GPU's utilization and temperature using nvidia-smi
USAGE=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits | head -n1)
TEMP=$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits | head -n1)
echo "GPU: ${USAGE}% ${TEMP}°C"