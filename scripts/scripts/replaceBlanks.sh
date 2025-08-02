#!/bin/bash

for FILE in *; do
  if [[ -f "$FILE" && "$FILE" == *" "* ]]; then
    NEW_NAME="${FILE// /_}"
    echo "Renombrando '$FILE' a '$NEW_NAME'"
    mv "$FILE" "$NEW_NAME"
  fi
done
