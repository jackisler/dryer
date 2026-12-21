# dryer-py

Structural duplicate finder for Clojure, Java, Go, TypeScript, Rust, Python, and Swift.

## How to work

- Follow the `ji-mode` skill for every code change.
- Write the test before you write the code.
- Follow Clean Code principles.
- Ask before pushing to a remote.

## Commands

```sh
make setup    # uv sync: create .venv and install dev dependencies
make check    # everything CI runs: lint, types, tests, CRAP, duplication, build
make format   # auto-fix lint and formatting
make hooks    # install pre-commit hooks
```

Add dependencies with `uv add <pkg>` (or `uv add --dev <pkg>`); commit `uv.lock`.

## Layout

- `src/dryer/`: production code
- `tests/`: tests
