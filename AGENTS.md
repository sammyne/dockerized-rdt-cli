# AGENTS.md

## Purpose

Docker packaging for [rdt-cli](https://github.com/public-clis/rdt-cli) (Python ≥ 3.10 Reddit CLI). No application source here.

## Upstream facts

- Install: `pip install git+https://github.com/public-clis/rdt-cli.git@main`
- Entry point: `rdt` (maps to `rdt_cli.cli:cli`)
- Build system: `hatchling`
- Key deps: `click`, `httpx`, `rich`, `browser-cookie3`, `pyyaml`

## Build & verify

```bash
docker build -t rdt-cli .
docker run --rm rdt-cli --help       # smoke test
docker run --rm rdt-cli popular      # no auth needed
```

## Constraints

- Base image: `python:3.10-slim` or newer 3.10+ slim (upstream requires `>=3.10`)
- Multi-stage build: builder needs `git` for pip install from GitHub; final stage must not include git
- `ENTRYPOINT` must be `["rdt"]` — container is a drop-in CLI replacement
- Auth: mount `~/.config/rdt-cli/` from host; browser cookie extraction cannot work inside the container
