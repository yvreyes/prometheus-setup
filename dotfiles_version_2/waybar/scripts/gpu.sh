#!/usr/bin/env bash
# Find an AMD GPU busy counter without assuming it is card0.
for busy_file in /sys/class/drm/card*/device/gpu_busy_percent; do
    if [[ -r "$busy_file" ]]; then
        read -r usage < "$busy_file"
        printf '%s%%\n' "$usage"
        exit 0
    fi
done
printf 'N/A\n'
