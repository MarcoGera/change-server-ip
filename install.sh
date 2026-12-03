#!/usr/bin/env bash
set -euo pipefail
if [ "${EUID:-$(id -u)}" -ne 0 ]; then
  echo "Run as root: sudo ./install.sh" >&2
  exit 1
fi
install -m 0755 ./change-server-ip /usr/local/bin/change-server-ip
echo "Installed: /usr/local/bin/change-server-ip"
echo "Run: change-server-ip NEW_IP [OLD_IP]"
