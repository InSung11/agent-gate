#!/bin/sh
cd "$(git rev-parse --show-toplevel)" || exit 2
status=0
uv run ruff check --fix --quiet --output-format concise >&2 || status=2
uv run ruff format --quiet >&2 || status=2
exit "$status"
