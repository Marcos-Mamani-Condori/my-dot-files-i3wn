#!/usr/bin/env bash

# 1. Matar cualquier instancia de polybar (no i3bar)
killall -q polybar

# 2. Esperar a que se cierren los procesos viejos
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# 3. Lanzar la barra
echo "---" | tee -a /tmp/polybar1.log
polybar bar1 2>&1 | tee -a /tmp/polybar1.log & disown

echo "Barra lanzada..."
