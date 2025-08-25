#!/bin/bash

BATCH_SIZE=3
CACHE_DIR="$HOME/.cache"

# Colores TokyoNight
GREEN='\033[38;2;158;206;106m'
CYAN='\033[38;2;125;207;255m'
YELLOW='\033[38;2;224;175;104m'
RESET='\033[0m'

progress-bar() {
	local current=$1
	local len=$2
	local bar_char="|"
	local empty_char=" "
	local length=50
	local perc_done=$((current * 100 / len))
	local num_bars=$((perc_done * length / 100))

	local i
	local s="["
	for ((i = 0; i < num_bars; i++)); do
		s+=$bar_char
	done
	for ((i = num_bars; i < length; i++)); do
		s+=$empty_char
	done
	s+="]"

	echo -ne "\r$s (${perc_done}%)"
}

process-files() {
	local items=("$@")
	for item in "${items[@]}"; do
		if [[ -f "$item" ]]; then
			rm -f "$item" 2>/dev/null
		elif [[ -d "$item" ]]; then
			rm -rf "$item" 2>/dev/null
		fi
	done
	sleep .01
}

# Verificar directorio
if [[ ! -d "$CACHE_DIR" ]]; then
    echo -e "${YELLOW}Warning:${RESET} Directory $CACHE_DIR does not exist"
    exit 1
fi

cd "$CACHE_DIR" || exit 1
shopt -s globstar nullglob

echo -e "${CYAN}Cleaning cache directory:${RESET} $CACHE_DIR"

# Buscar archivos y directorios con "cache" en el nombre
echo "Finding cache files and directories..."
cache_items=(./**/*cache* ./*/cache ./*cache*)
len=${#cache_items[@]}

if [[ $len -eq 0 ]]; then
    echo -e "${YELLOW}No cache items found${RESET}"
    exit 0
fi

echo -e "Found ${GREEN}${len}${RESET} cache items\n"

# Mostrar qué se va a borrar (opcional)
echo -e "${CYAN}Preview of items to delete:${RESET}"
for item in "${cache_items[@]:0:5}"; do
    if [[ -f "$item" ]]; then
        echo "  📄 $item"
    elif [[ -d "$item" ]]; then
        echo "  📁 $item"
    fi
done
[[ $len -gt 5 ]] && echo "  ... and $((len-5)) more items"

echo -e "\n${YELLOW}Press Enter to continue or Ctrl+C to cancel...${RESET}"
read -r

# Procesar en lotes
for ((i=0; i < len; i += BATCH_SIZE)); do
	progress-bar "$((i+BATCH_SIZE < len ? i+BATCH_SIZE : len))" "$len"
	process-files "${cache_items[@]:i:BATCH_SIZE}"
done

echo -e "\n${GREEN}✓ Cache cleanup completed!${RESET}"
cd - >/dev/null
