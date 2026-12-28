#!/usr/bin/env bash
# Portfolio example: read-only checks, not an original deployed script.
set -u
if (( $# > 1 )); then
  printf '%s\n' 'Usage: health-check.sh [https://authorized-public-url]' >&2
  exit 2
fi
if (( $# == 1 )) && [[ "$1" != https://* ]]; then
  printf '%s\n' 'Optional endpoint must use HTTPS.' >&2
  exit 2
fi
status=0
printf '%s\n' '=== NGINX syntax ==='
nginx -t || status=1
printf '\n%s\n' '=== Core service status ==='
for service in nginx firewalld sshd zabbix-agent; do
  if systemctl is-active --quiet "$service"; then
    printf '%-20s %s\n' "$service" active
  else
    printf '%-20s %s\n' "$service" 'inactive or unavailable'
    status=1
  fi
done
printf '\n%s\n' '=== SELinux ==='
getenforce || status=1
printf '\n%s\n' '=== Certificate renewal timer ==='
systemctl is-active certbot-renew.timer || status=1
systemctl is-enabled certbot-renew.timer || status=1
printf '\n%s\n' '=== Root filesystem ==='
df -h / || status=1
if (( $# == 1 )); then
  printf '\n%s\n' '=== Authorized HTTPS endpoint ==='
  curl --head --silent --show-error --fail --max-time 15 --proto '=https' -- "$1" || status=1
fi
exit "$status"
