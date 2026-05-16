# WARP VPN - Control para opencode

Controla Cloudflare WARP (1.1.1.1) desde opencode (agente IA).

## Scripts

| Comando          | Script            | Acción                    |
|------------------|-------------------|---------------------------|
| `bash warp-on.sh`    | Encender          | Conecta WARP VPN          |
| `bash warp-off.sh`   | Apagar            | Desconecta WARP VPN       |
| `bash warp-status.sh` | Estado          | Muestra estado conexión   |

## Integración con opencode

El archivo `AGENTS.md` instruye al agente para ejecutar estos scripts
cuando el usuario diga "enciende vpn", "apaga vpn" o "estado vpn".

## Requisitos

- `cloudflare-warp` instalado (`warp-cli`)
- `sudo` para iniciar el servicio warp-svc
- Registro inicial de WARP: `warp-cli register`

## Licencia

MIT
