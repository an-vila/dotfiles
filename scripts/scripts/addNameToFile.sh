#!/bin/bash

DATE=$(date +%F)

read -p "Introduce una extension: " EXTENSION
read -p "Introduce un prefijo a la extension (ENTER para ${DATE}): " PREFIX

if [ -z "$PREFIX" ]; then
  PREFIX="$DATE"
fi

for FILE in *.${EXTENSION}; do
  NEW_FILE="${PREFIX}_${FILE}"
  echo "Renombrando $FILE a ${NEW_FILE}."
  mv $FILE ${NEW_FILE}
done
