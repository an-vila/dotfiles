#!/bin/bash

# Definir los umbrales para las catualizaciones

threshold_green=0
threshold_yellow=25
threshold_red=100

# Calcular las catualizaciones disponibles

updates=$(dnf check-update --quiet 2>/dev/null | grep -v "^$" | wc -l)

# Salida en formato JSON para el modulo custo mde Waybar

css_class="green"

if [ "$updates" -gt $threshold_yellow ]; then
  css_class="yellow"
elif [ "$updates" -gt $threshold_red ]; then
  css_class="red"
fi

if [ "$updates" -gt $threshold_green ]; then
  printf '{"text": "%s", "alt": "%s", "tooltip": "%s Updates", "class": "%s"}' "$updates" "$updates" "$updates" "$css_class"
else
  printf '{"text": "0", "alt": "0", "tooltip": "0 Updates", "class": "green"}'
fi
