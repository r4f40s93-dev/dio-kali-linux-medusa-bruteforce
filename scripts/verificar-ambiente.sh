#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:-192.168.56.20}"
echo "[LAB] Endereços locais:"; ip -br a
echo "[LAB] Verificando ping para ${TARGET}:"; ping -c 2 -W 2 "$TARGET" || true
if command -v nmap >/dev/null 2>&1; then
  echo "[LAB] Varredura limitada aos serviços do exercício:"; nmap -sV -p 21,80,139,445 "$TARGET"
else
  echo "[INFO] Nmap não instalado."
fi
