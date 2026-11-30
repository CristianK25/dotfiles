# Dotfiles de Configuración de Agentes IA

Repositorio central y agnóstico para sincronizar reglas globales, skills y subagentes entre cualquier PC (Antigravity IDE/CLI, OpenCode, Zed).

## Estructura

- `AGENTS.md`: reglas globales maestras (se enlaza como `~/.gemini/GEMINI.md` y `~/.config/opencode/AGENTS.md`).
- `skills/`: todas las skills globales consolidadas en una sola carpeta (enlazada a `~/.agents/skills` y `~/.gemini/config/skills`).
- `agents/`: definiciones de subagentes personalizados (enlazada a `~/.gemini/agents`).
- `install.sh`: crea symlinks de forma segura (haciendo backup automático si existían archivos previos).

## Instalación en una PC nueva

```bash
git clone <url-de-tu-repo> ~/personal/dotfiles
cd ~/personal/dotfiles
chmod +x install.sh
./install.sh
```

> **Nota para Zed:** Zed lee automáticamente los `AGENTS.md` de cada proyecto; para tus reglas globales, podés importar `AGENTS.md` en el panel de *Rules* de Zed.
