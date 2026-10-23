# Autocommit — eco-bogota (monorepo)

Usar **`/auto-commit`** solo cuando el usuario lo pida. Indica el subproyecto en el scope:

- `app(...)` — Flutter en `app/`
- `web(...)` — Next.js en `web/`
- `api(...)` — NestJS en `api/`
- `cursor`, `ci`, `docs` — raíz del monorepo

Ver reglas específicas:

- [app/.cursor/commands/auto-commit.md](../app/.cursor/commands/auto-commit.md)
- [web/.cursor/commands/auto-commit.md](../web/.cursor/commands/auto-commit.md)
- [api/.cursor/commands/auto-commit.md](../api/.cursor/commands/auto-commit.md)

Commit con `git commit -F /tmp/commit-msg.txt`. **No push** salvo petición explícita.
