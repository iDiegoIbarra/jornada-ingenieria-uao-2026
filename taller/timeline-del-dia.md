# Timeline y checklist · jueves 26 de noviembre

## Horario

| Hora | Qué pasa | Dónde |
|---|---|---|
| 13:15 | Checklist de salida (abajo) | Casa |
| **14:10** | Llegada y recibimiento | Auditorio de Medicina |
| 14:10–14:25 | Montaje (abajo) | Auditorio de Medicina |
| **14:30–15:05** | Conferencia (35 min) | Auditorio de Medicina |
| 15:05–15:20 | Demo CampusFest (15 min) | Auditorio de Medicina |
| 15:20–15:30 | Preguntas + invitación al taller | Auditorio de Medicina |
| 15:30–15:45 | Traslado y arrancar marcador | → Aula C24 |
| **15:45–18:00** | Taller (135 min) | Aula C24 |

## Taller (15:45–18:00)

| Hora | Bloque | Min |
|---|---|---|
| 15:45 | Arranque y reglas | 10 |
| 15:55 | ¿Qué es GitHub Actions? | 15 |
| 16:10 | Setup: template, Pages, registro | 15 |
| 16:25 | Bug guiado (BUG-0) | 30 |
| 16:55 | Pausa y rescate | 5 |
| 17:00 | Competencia (7 bugs) | 40 |
| 17:40 | Respaldo manual | 5 |
| 17:45 | Premiación y cierre | 15 |

## Checklist de salida (13:15)

- [ ] Laptop cargada + cargador + adaptador HDMI/USB-C
- [ ] `C:\Repos\Personal\taller-github-actions` → `git status` → *working tree clean*
- [ ] Presentación: `npm run build` ya hecho en `conferencia-uao-slides` (para `npm run offline`)
- [ ] Celular cargado, `notas-celular.html` abierto, pantalla con 10 min de espera
- [ ] Reloj cargado y emparejado con la laptop
- [ ] Tablet cargada + cable USB-C → HDMI + `Conferencia-v7.pdf` en la tablet
- [ ] ChatGPT en la tablet con el Proyecto “Jornada UAO” listo
- [ ] Identificación oficial
- [ ] Hotspot del celular listo

## Montaje en el auditorio (14:10–14:25)

1. Proyector + HDMI. Probar extender (presentador en laptop) o duplicar.
2. Doble clic en **Iniciar-Conferencia-UAO** (escritorio): abre la presentación (http://localhost:4000 → `F`) y CampusFest (http://localhost:5173/?hoy=2026-11-26).
3. Pestañas para la demo: repo https://github.com/iDiegoIbarra/campusfest-demo (sesión iniciada como iDiegoIbarra), sitio https://idiegoibarra.github.io/campusfest-demo/?hoy=2026-11-26 y ChatGPT en chat nuevo (zoom 150 %). No proyectes la app de Copilot.
4. Probar el reloj: avanzar y retroceder.
5. Agua · celular en No molestar · notas en la tarjeta 1.

## Entre conferencia y taller (15:30–15:45)

1. Terminal, marcador:
   ```powershell
   Remove-Item Env:GH_TOKEN -ErrorAction SilentlyContinue
   $env:GITHUB_TOKEN = (gh auth token)
   $env:MARCADOR_ISSUE = "iDiegoIbarra/campusfest#1"
   node instructor/marcador/server.mjs
   ```
2. Proyectar http://localhost:8080 (marcador). Pestañas: template, Issue #1.
3. Revisar https://www.githubstatus.com
