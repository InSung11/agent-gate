# Quality gates
편집 뒤 `uv run ruff check --fix`와 `uv run ruff format`을 실행한다.
끝내기 전 `uv run ruff check`와 `uv run ruff format --check`를 통과한다.
`# noqa`나 Ruff 설정 변경으로 규칙을 끄지 않는다.
