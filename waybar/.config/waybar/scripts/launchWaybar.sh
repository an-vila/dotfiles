#!/bin/bash

# Cerrar todas las instancias de Waybar
killall waybar

# Cargar Waybar con la configuracion segun el usuario
if [[ $USER = "andervilarino" ]]; then
  waybar -c ~/.config/waybar/config.jsonc &
  -s ~/.config/waybar/style.css
else
  waybar &
fi
