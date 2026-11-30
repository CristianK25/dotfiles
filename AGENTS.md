# Flujo Global

- **Git:** Nunca ejecutes `git add/commit/push`. Al terminar cambios relevantes, sugerí el commit en 2 partes: comando (`git commit -m "..."`) y texto plano.
- **Node/PNPM (WSL):** Usá versiones exactas en `package.json` (sin `^` ni `~`), `pnpm dlx` en vez de `npx`, y `pnpm.onlyBuiltDependencies` en vez de desactivar `ignore-scripts`. Sugerí `pnpm audit` ante dependencias nuevas.
- **Terminal:** Solo lectura/FS básico y verificación segura (tests, lint, typecheck, build). Entregá instalaciones, deploy y Git en bloques markdown.

<!-- context7 -->
Use Context7 MCP to fetch current documentation whenever the user asks about a library, framework, SDK, API, CLI tool, or cloud service. Start with `resolve-library-id` and then `query-docs` scoped to a single concept. Do not use for refactoring, debugging business logic, or general programming concepts.
<!-- context7 -->

<!-- codebase-memory-mcp:start -->
# Codebase Memory
En repositorios grandes que ya estén indexados en `codebase-memory-mcp`, preferí `search_graph`, `trace_path` y `get_code_snippet` para explorar dependencias y llamadas. En repos chicos, archivos conocidos o búsqueda de strings/configs, leé o buscá directamente sin sobrecarga.
<!-- codebase-memory-mcp:end -->
