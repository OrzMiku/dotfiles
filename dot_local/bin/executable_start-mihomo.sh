#!/bin/bash
TUN_DEVICE="utun255"
PROXY_HOST="127.0.0.1"
PROXY_PORT="7890"

sudo -v || exit 1

sudo ifconfig "$TUN_DEVICE" down

networksetup -listallnetworkservices | tail -n +2 | while IFS= read -r service; do
  [[ "$service" == \** ]] && continue
  sudo networksetup -setwebproxy             "$service" "$PROXY_HOST" "$PROXY_PORT"
  sudo networksetup -setsecurewebproxy       "$service" "$PROXY_HOST" "$PROXY_PORT"
  sudo networksetup -setsocksfirewallproxy   "$service" "$PROXY_HOST" "$PROXY_PORT"
  sudo networksetup -setwebproxystate        "$service" on
  sudo networksetup -setsecurewebproxystate  "$service" on
  sudo networksetup -setsocksfirewallproxystate "$service" on
done

exec sudo mihomo
