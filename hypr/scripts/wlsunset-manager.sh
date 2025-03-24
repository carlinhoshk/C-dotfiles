#!/bin/bash

HOUR=$(date +%H)

if [ "$HOUR" -ge 19 ] || [ "$HOUR" -lt 7 ]; then
  # Se não estiver rodando, ativa
  if ! pgrep -x "wlsunset" >/dev/null; then
    wlsunset -T 5000 &
    echo "Wlsunset ativado (modo noite)"
  fi
else
  # Se estiver rodando fora do horário, mata
  if pgrep -x "wlsunset" >/dev/null; then
    pkill wlsunset
    echo "Wlsunset desativado (modo dia)"
  fi
fi
