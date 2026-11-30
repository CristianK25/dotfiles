#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_item() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    local backup="${dst}.backup.$(date +%Y%m%d%H%M%S)"
    echo "Backup existente: $dst -> $backup"
    mv "$dst" "$backup"
  fi

  ln -s "$src" "$dst"
  echo "Enlazado: $dst -> $src"
}

echo "=== Instalando dotfiles de IA desde $DOTFILES_DIR ==="

# 1. Reglas globales (Antigravity / Gemini + OpenCode)
link_item "$DOTFILES_DIR/AGENTS.md" "$HOME/.gemini/GEMINI.md"
link_item "$DOTFILES_DIR/AGENTS.md" "$HOME/.config/opencode/AGENTS.md"

# 2. Skills globales unificadas (OpenCode + Antigravity / estándar .agents)
link_item "$DOTFILES_DIR/skills" "$HOME/.agents/skills"
link_item "$DOTFILES_DIR/skills" "$HOME/.gemini/config/skills"

# 3. Subagentes personalizados
link_item "$DOTFILES_DIR/agents" "$HOME/.gemini/agents"

echo "=== Listo. Todos tus agentes comparten ahora las mismas reglas y skills. ==="
