---
name: sync-dotfiles
description: >-
  Sincroniza reglas globales (GEMINI.md -> AGENTS.md), skills globales y
  subagentes de esta PC hacia el repositorio /home/cristian/personal/dotfiles
  sin tocar credenciales ni ejecutar git add/commit/push. Activar cuando el
  usuario pida actualizar, sincronizar o respaldar sus dotfiles de IA.
---

# Skill: Sync Dotfiles de IA (`/home/cristian/personal/dotfiles`)

Mantiene actualizado el repositorio maestro de dotfiles de IA (`/home/cristian/personal/dotfiles`) con cualquier cambio nuevo en reglas globales, skills o subagentes del equipo local (WSL).

## 1. Reglas de Seguridad (No negociables)

1. **Nunca copiar credenciales ni secretos:** jamás copiar `*.token`, `*.key`, `*.pem`, `.env*`, `oauth_creds.json`, `google_accounts.json`, `settings.json`, `state.json`, `history/` ni `logs/`.
2. **Nunca ejecutar Git de escritura:** no correr `git add`, `git commit` ni `git push`. Solo lectura (`git status`, `git diff --stat`) y entregar el commit sugerido en 2 partes al usuario.
3. **Respetar symlinks:** si `~/.gemini/GEMINI.md`, `~/.agents/skills`, `~/.gemini/config/skills` o `~/.gemini/agents` ya son symlinks apuntando a `/home/cristian/personal/dotfiles`, **no sobrescribir ni copiar sobre sí mismos**; solo auditar el estado con `git status`.

---

## 2. Mapa de Sincronización (Origen → Destino)

- **Reglas globales:**
  - `~/.gemini/GEMINI.md` → `/home/cristian/personal/dotfiles/AGENTS.md`
- **Skills globales (fusionar sin borrar skills existentes salvo pedido explícito):**
  - `~/.gemini/skills/*` → `/home/cristian/personal/dotfiles/skills/`
  - `~/.agents/skills/*` → `/home/cristian/personal/dotfiles/skills/`
  - `~/.gemini/config/skills/*` → `/home/cristian/personal/dotfiles/skills/`
  - *(Prioridad en caso de duplicado: `~/.gemini/config/skills/` prevalece sobre `~/.agents/skills/` y `~/.gemini/skills/`).*
- **Subagentes personalizados:**
  - `~/.gemini/agents/*` → `/home/cristian/personal/dotfiles/agents/`

---

## 3. Procedimiento

1. **Verificar si ya usa symlinks:**
   Comprobar con `ls -ld ~/.gemini/GEMINI.md ~/.agents/skills ~/.gemini/config/skills ~/.gemini/agents`.
2. **Sincronizar solo los orígenes que NO sean symlinks** apuntando al destino:
   - Copiar `GEMINI.md` a `AGENTS.md` si difieren.
   - Copiar skills nuevas o actualizadas hacia `/home/cristian/personal/dotfiles/skills/` (preservando archivos `.json` de schemas internos de cada skill).
   - Copiar subagentes nuevos o actualizados hacia `/home/cristian/personal/dotfiles/agents/`.
3. **Auditar cambios (solo lectura):**
   Correr `git -C /home/cristian/personal/dotfiles status -s` para verificar que no se haya colado ningún archivo sensible ni basura temporal.
4. **Entregar al usuario:**
   - Resumen corto de archivos agregados o modificados.
   - Comando sugerido de `git add` + `git commit -m "..."` y el mensaje en texto plano en 2 partes.
