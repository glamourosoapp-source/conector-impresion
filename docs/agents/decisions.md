# Decisiones técnicas — PrintAgent
Decisiones vigentes. No contradecir sin consultar. Las reemplazadas se marcan, no se borran.
Solo las de este repo; las que cruzan repos están en el `docs/agents/decisions.md` del workspace (se citan como "raíz D-0XX").

## D-001 — Solo loopback, con token
- Fecha: 2026-09-13
- Estado: vigente
- Contexto: Recibe órdenes de impresión desde el navegador.
- Decisión: Escucha en 127.0.0.1 y valida token y origen.
- Consecuencias: No exponerlo a la red de la tienda.
- Fuente: 9d1b57b

## D-002 — Respaldo de la cola de ventas
- Fecha: 2026-09-18
- Estado: vigente
- Contexto: El navegador puede perder sus datos.
- Decisión: El conector guarda copia de las ventas sin subir.
- Consecuencias: Cambiar el formato exige compatibilidad.
- Fuente: 77ba82d

## D-003 — Se llama Conector, pero conserva sus identificadores
- Fecha: 2026-09-19
- Estado: vigente
- Contexto: "Agente" se confundía con el agente de IA.
- Decisión: Cambia el nombre visible, no carpetas ni claves.
- Consecuencias: No renombrar identificadores.
- Fuente: 3c78995

## D-004 — Versiones de uno en uno
- Fecha: 2026-10-13
- Estado: vigente
- Contexto: Se lee por teléfono y debe ser claro.
- Decisión: Sube solo el último número.
- Consecuencias: `main.go`, `installer/setup.iss` y etiqueta coinciden.
- Fuente: 623a002
