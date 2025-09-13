#!/bin/bash

bookmark="$(wl-paste --primary)"
if [[ -z $bookmark ]]; then
  bookmark="$(wl-paste)"
fi

if [[ -z $bookmark ]]; then
  notify-send "Marcadores" "Nada seleccionado ni copiado"
  exit 1
fi
file="$HOME/Documentos/Bookmarks"

if grep -q "^$bookmark$" "$file"; then
  notify-send "¡Error!" "El marcador ya existe"
else
  notify-send "¡Marcador añadido!" "La dirección se ha incluido a los marcadores"
  echo "$bookmark" >>"$file"
fi
