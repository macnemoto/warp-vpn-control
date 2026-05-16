# WARP VPN - Control para Agentes (IA)

Este proyecto controla la VPN de Cloudflare WARP (1.1.1.1).

## Comandos para el agente

Cuando el usuario diga "enciende vpn", "enciende warp", "conecta warp":
  Debes ejecutar: `bash warp-on.sh`

Cuando el usuario diga "apaga vpn", "apaga warp", "desconecta warp":
  Debes ejecutar: `bash warp-off.sh`

Cuando el usuario diga "estado vpn", "como esta warp", "funciona?":
  Debes ejecutar: `bash warp-status.sh`

## Reglas estrictas para el agente

1. NO modifiques ningún archivo en este directorio.
2. NO ejecutes `warp-cli` directamente. Usa SIEMPRE los scripts.
3. NO ejecutes `warp-cli registration` bajo ninguna circunstancia.
4. Lo único que puedes hacer es ejecutar los scripts warp-on.sh, warp-off.sh, warp-status.sh.
5. Responde siempre al usuario con el resultado del comando ejecutado.

## Troubleshooting

Si warp-on.sh falla:
  - Ejecuta: `sudo systemctl start warp-svc`
  - Espera 2 segundos
  - Vuelve a ejecutar: `bash warp-on.sh`

Para verificar manualmente si WARP está activo:
  curl -s https://cloudflare.com/cdn-cgi/trace/
  # Debe mostrar "warp=on" si está conectado
