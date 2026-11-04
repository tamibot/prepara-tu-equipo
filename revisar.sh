#!/bin/bash
# Revisa si tu Mac está lista para la capacitación. Solo mira: no instala ni cambia nada.
export PATH="$HOME/.local/bin:$PATH"
faltan=0
bien() { echo "  ✅ $1"; }
mal() { echo "  ❌ $1"; echo "     → $2"; faltan=$((faltan + 1)); }

echo
echo "Revisando tu Mac..."
echo

sistema=$(sw_vers -productVersion)
if [ "${sistema%%.*}" -ge 13 ]; then bien "macOS $sistema"; else mal "macOS $sistema" "Actualiza a macOS 13 o más nuevo."; fi

ram=$(($(sysctl -n hw.memsize) / 1073741824))
if [ "$ram" -ge 4 ]; then bien "Memoria: $ram GB"; else mal "Memoria: $ram GB" "Se necesitan 4 GB. Avisa al grupo."; fi

libre=$(df -g "$HOME" | awk 'NR==2 {print $4}')
if [ "$libre" -ge 30 ]; then bien "Espacio libre: $libre GB"; else mal "Espacio libre: $libre GB" "Libera hasta tener 30 GB."; fi

if [ -d "/Applications/Claude.app" ] || [ -d "$HOME/Applications/Claude.app" ]; then
  bien "App de Claude instalada"
else
  mal "Falta la app de Claude" "Descárgala de https://claude.com/download"
fi

if command -v claude >/dev/null 2>&1; then
  bien "Claude Code: $(claude --version 2>/dev/null)"
else
  mal "Falta Claude Code" "Instálalo: curl -fsSL https://claude.ai/install.sh | bash"
fi

echo
if [ "$faltan" -eq 0 ]; then
  echo "🎉 Tu laptop está lista. Envía una captura de esta pantalla al grupo."
else
  echo "Te falta resolver: $faltan. Corrígelo y vuelve a pegar el comando."
fi
echo
