#!/bin/bash

echo "=================================="
echo "       WIFI PROFILE VIEWER"
echo "=================================="

if ! command -v nmcli >/dev/null 2>&1; then
echo "NetworkManager is not installed."
exit 1
fi

echo ""
echo "Previously saved WiFi profiles:"
echo ""

nmcli -t -f NAME,TYPE connection show |
while IFS=: read -r name type
do
if [ "$type" = "802-11-wireless" ]; then
echo "WiFi Name: $name"
echo "Status: Saved Profile"
echo "--------------------------"
fi
done

echo ""
echo "WiFi profile listing completed!"
