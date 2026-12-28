#!/usr/bin/env bash
# Prepara y comprueba la configuración de agentes de este repo. Se puede correr
# las veces que haga falta. La fuente única es AGENTS.md; esto solo crea el
# enlace para herramientas que no leen .agents/skills y valida las skills.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
fallas=0
ok() { printf '✅ %s\n' "$*"; }
mal() { printf '❌ %s\n' "$*"; fallas=$((fallas + 1)); }

if [ -f AGENTS.md ]; then ok "AGENTS.md existe"; else mal "falta AGENTS.md"; fi

# 1. Enlace .claude/skills → ../.agents/skills
if [ -d .agents/skills ]; then
  mkdir -p .claude
  if [ -e .claude/skills ] && [ ! -L .claude/skills ]; then
    mal ".claude/skills es una carpeta real: mueve su contenido a .agents/skills y bórrala"
  else
    ln -sfn ../.agents/skills .claude/skills
    if [ "$(readlink .claude/skills)" = "../.agents/skills" ] && [ -d .claude/skills/ ]; then
      ok ".claude/skills → ../.agents/skills"
    else
      mal "no se pudo crear el enlace .claude/skills (en Windows, activa el modo de desarrollador)"
    fi
  fi
else
  ok "este repo no tiene skills propias"
fi

# 2. Ningún CLAUDE.md. No entra a dependencias, estado local ni otros repos anidados.
encontrados=$(find . -mindepth 1 \
  \( -type d \( -name node_modules -o -name .git -o -name .eve -o -name .next -o -exec test -e '{}/.git' \; \) -prune \) \
  -o \( -name 'CLAUDE.md' -o -name 'CLAUDE.local.md' \) -print)
if [ -z "$encontrados" ]; then
  ok "no hay ningún CLAUDE.md"
else
  mal "las instrucciones van en AGENTS.md; mueve su contenido y borra:"
  printf '%s\n' "$encontrados" | sed 's/^/     /'
fi

# 3. Frontmatter de cada skill
for archivo in .agents/skills/*/SKILL.md; do
  [ -f "$archivo" ] || continue
  carpeta=$(basename "$(dirname "$archivo")")
  cabecera=$(awk 'NR==1 && $0!="---"{exit} NR>1 && $0=="---"{exit} NR>1{print}' "$archivo")
  nombre=$(printf '%s\n' "$cabecera" | sed -n 's/^name: *//p')
  descripcion=$(printf '%s\n' "$cabecera" | sed -n 's/^description: *//p')
  if [ "$nombre" != "$carpeta" ]; then
    mal "skill $carpeta: name es '$nombre' y debe ser '$carpeta'"
  elif [ -z "$descripcion" ]; then
    mal "skill $carpeta: falta description"
  else
    ok "skill $carpeta"
  fi
done

if [ "$fallas" -gt 0 ]; then printf '\n%s comprobación(es) con error.\n' "$fallas"; exit 1; fi
