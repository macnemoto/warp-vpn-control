#!/bin/bash
if ! systemctl is-active --quiet warp-svc 2>/dev/null; then
    echo "Iniciando warp-svc..."
    sudo systemctl start warp-svc
    sleep 2
fi
echo "Conectando WARP..."
warp-cli --accept-tos connect
echo "Verificando..."
sleep 2
curl -s https://cloudflare.com/cdn-cgi/trace/ | grep "warp"
