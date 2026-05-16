#!/bin/bash
echo "=== Estado de WARP ==="
warp-cli --accept-tos status 2>&1
echo ""
echo "=== Verificación Cloudflare ==="
curl -s https://cloudflare.com/cdn-cgi/trace/ | grep -E "warp|colo"
