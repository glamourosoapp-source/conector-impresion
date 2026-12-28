# Historial — PrintAgent
Entradas más recientes arriba. Lo anterior al 2026-12-28 se reconstruyó de git: mensual lo antiguo y por función los últimos dos meses.

Formato de cada entrada:

```markdown
## YYYY-MM-DD — <título de la tarea>
- Herramienta / agente: <Claude Code | Codex | Cursor | Orca | T3 | humano>
- Rama / commits: <rama> / <hashes cortos>
- Qué se hizo: <2-4 líneas>
- Archivos clave: `…`
- Decisiones: D-00X (si aplica)
- Pendientes: …
```

## 2026-12-28 — Migración a configuración agnóstica de IA
- Herramienta / agente: Claude Code
- Rama / commits: chore/agents-migration / este commit
- Qué se hizo: Instrucciones reunidas en `AGENTS.md`, skills en `.agents/skills/` y memoria en `docs/agents/`. Se quitó `CLAUDE.md` sin perder reglas útiles; las contraseñas de prueba no se copiaron.
- Archivos clave: `AGENTS.md`, `docs/agents/`, `scripts/agents-setup.sh`
- Decisiones: raíz D-001
- Pendientes: integrar la rama

## 2026-10-13 — Conector en Go y numeración
- Herramienta / agente: reconstruido de git
- Rama / commits: feat/pos-multisucursal / bfa46c0, 66b87a2, 623a002
- Qué se hizo: Sin ventana, compatible con Windows 7 y 32 bits, y regla de versiones.
- Archivos clave: `main.go`
- Decisiones: raíz D-011, D-004
- Pendientes: —

## 2026-09-29 — Primera versión pública
- Herramienta / agente: reconstruido de git
- Rama / commits: feat/pos-multisucursal / 9d1b57b a 061a524
- Qué se hizo: Impresión térmica, respaldo de ventas, nombre nuevo y publicación automática.
- Archivos clave: `installer/setup.iss`
- Decisiones: D-001 a D-003
- Pendientes: —
