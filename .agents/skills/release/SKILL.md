---
name: release
description: Cómo se publica una versión del conector de impresión. Solo documentación; subir la etiqueta publica a las sucursales y pide confirmación.
---

# Publicar el conector

## Cuándo usar
Cuando un cambio debe llegar a las sucursales. **Subir la etiqueta publica: pide confirmación.**

## Pasos
1. Corre `go vet ./...` y `go test ./...`.
2. Sube la versión en `main.go` (`version`) y en `installer/setup.iss` (`MyAppVersion`): el último número, de uno en uno.
3. Haz el commit y crea la etiqueta `vX.Y.Z`. GitHub Actions compila y publica el instalador.
4. Comprueba que la publicación tenga `setup-conector-impresion.exe`: la caja descarga siempre la última.
5. Las sucursales no se actualizan solas: hay que reinstalar en cada PC.

## Archivos de referencia
- `README.md` — proceso completo y alternativa a mano
- `.github/workflows/release.yml` — compilación y publicación
- `installer/setup.iss` — instalador

## Checklist de salida
- [ ] Las dos versiones coinciden con la etiqueta
- [ ] Sigue en Go 1.20
- [ ] Probado en una impresora real o dicho que falta
