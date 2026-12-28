# PrintAgent — Conector de impresión

Servicio local en Go que imprime los tickets de la caja en la impresora térmica de cada sucursal, sin el diálogo del navegador. Detalle en `README.md`.

## ⚠️ Protocolo obligatorio para cualquier agente
Este archivo es la única fuente de instrucciones de este repo, sin importar la herramienta. No crees `CLAUDE.md` ni reglas propias de una herramienta.

**Al iniciar:** lee `docs/agents/progress.md`, `docs/agents/decisions.md` y las últimas 10 entradas de `docs/agents/history.md`. Si la tarea encaja con una skill de `.agents/skills/`, síguela.

**Al terminar, en el mismo commit:** entrada nueva al inicio de `history.md`, `progress.md` al día y, si hubo una decisión no trivial, `decisions.md`.

**Workspace:** este repo es parte de CRM Glamouroso. Las reglas generales, las specs (`docs/product-specs/`) y las decisiones que cruzan repos están en el `AGENTS.md` de la carpeta que lo contiene; desde un worktree, en `CRM-Glamouroso/`. Si no tienes acceso a ella, pídela antes de cambiar contrato, datos o reglas de negocio.

## Peligros
- **Go 1.20 fijo** (`go.mod`): es la última versión que compila para Windows 7 y 8, y hay sucursales con equipos viejos. No la subas.
- **No renombres** la carpeta de datos `GlamourosoPrintAgent`, la clave `pos.printAgent` ni los identificadores: desemparejaría las cajas ya configuradas.
- Escucha **solo en loopback** y exige token y origen permitido.
- Guarda el respaldo de ventas sin subir de la caja (`backup.go`): perderlo es perder ventas.
- Una etiqueta `v*` publica un instalador que descargan las sucursales.

## Comandos
| Acción | Comando | Verificado |
|---|---|---|
| Test | `go test ./...` | ✅ 2026-12-28 |
| Revisión estática | `go vet ./...` | ✅ 2026-12-28 |
| Test de uno | `go test -run <Nombre> .` | no ejecutado |
| Dev | `GLAM_AGENT_DATA_DIR=/tmp/glam-agent go run .` | no ejecutado |
| Build Windows | ver `README.md`, "El ejecutable" | no ejecutado |

## Estructura
- `main.go` arranque y versión · `server.go` HTTP · `config.go` configuración y token · `backup.go` respaldo · `printers_windows.go` y `printers_other.go` impresoras · `installer/setup.iss` instalador.

## Convenciones
- Un solo paquete `main`, sin dependencias externas. Lo específico de Windows va en archivos con sufijo `_windows.go`.
- Pruebas en `server_test.go`.

## Skills
`release` (publicar una versión).

## Git y límites
- Commits: `feat(alcance): descripción en español`, **sin firmas de IA**. Nunca `push --force` a ramas compartidas ni `.env*`.
- Pide confirmación antes de: dependencias, etiquetas de versión y cambios en `.github/workflows/release.yml`.
