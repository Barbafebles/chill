# ❄️ Chill

Panel de terminal para macOS que muestra en tiempo real CPU, memoria, temperatura, batería, red y los procesos que más consumen. Escrito en Swift, sin dependencias externas.

```text
┌─── TELEMETRY & HARDWARE MONITOR ───────────────────────────── [ macOS ] ──────┐
│  ❄️  APPLE SILICON DASHBOARD           Uptime: 10d 13h  Refresh: 1.5s         │
├─── CPU & RESOURCES ────────────────────────┬─── THERMALS & COOLING ───────────┤
│  CPU Load:  [▰▰▰▰▱▱▱▱▱▱▱▱▱▱▱▱]  25.0%      │  SoC Avg:       32.5 °C          │
│  Topology:  10 Active Cores                │  Peak Temp:     51.8 °C          │
├─── UNIFIED MEMORY & NETWORK ───────────────┼─── BATTERY & FANS ───────────────┤
│  RAM Usage: [▰▰▰▰▰▰▰▰▰▰▰▱▱▱▱▱]  73.6%      │  Battery:   [▰▰▰▰▰▰▱▱] 77% 🔋    │
│  Allocated: 11.8 / 16.0 GB                 │  Health:    N/A (196 Cycles)     │
└───────────────────────────────────────────────────────────────────────────────┘
```

*Vista resumida del panel, con valores de ejemplo.*

## Uso

Necesitas macOS 13 o posterior y Swift 6 (incluido en Xcode 16).

```sh
git clone https://github.com/Barbafebles/chill.git
cd chill
swift run -c release chill
```

| Tecla | Acción |
| --- | --- |
| `Q` / `X` | Salir |
| `P` | Ordenar procesos por CPU o memoria |
| `+` / `-` | Actualizar más despacio o más rápido |
| `S` | Prueba de carga de la CPU durante 3 segundos |

## Cómo funciona

- `SystemMetrics.swift` obtiene CPU y memoria con las APIs Mach, y batería, red y procesos con `ioreg`, `netstat` y `ps`.
- `SMCBridge.swift` lee los sensores de temperatura mediante IOHID.
- `main.swift` dibuja el panel y gestiona el teclado.

```sh
swift test
```

## Limitaciones

- Solo muestra información: no controla los ventiladores.
- Los sensores usan APIs privadas de Apple, así que algún dato puede faltar según el modelo. Está probado en un Mac con Apple Silicon.
- El margen térmico se calcula respecto a 100 °C, no al límite real de cada chip.

## Licencia

[MIT](./LICENSE)
