#!/bin/bash

GMAIL_SERVER="imap.gmail.com"
GMAIL_PORT="993"
USERNAME="andervlrn@gmail.com"
PASSWORD="qevd ulap jini yddf"

get_email_unread() {
  timeout 10 curl -s \
    --url "imaps://$GMAIL_SERVER:$GMAIL_PORT/INBOX" \
    --user "$USERNAME:$PASSWORD" \
    --request "STATUS INBOX (UNSEEN)" \
    2>/dev/null |
    grep -o 'UNSEEN [0-9]*' |
    grep -o '[0-9]*' |
    head -1
}

unread_count=$(get_email_unread)
if [ -z "$unread_count" ] || ! [[ "$unread_count" =~ ^[0-9]+$ ]]; then
  unread_count=0
fi

if [ "$unread_count" -gt 0 ]; then
  tooltip_text="$unread_count emails sin leer"
else
  tooltip_text="No hay mails nuevos"
fi

# JSON para Waybar
printf '{"text": "%s", "alt": "%s", "tooltip": "%s"}' "$unread_count" "$unread_count" "$tooltip_text"
