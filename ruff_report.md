# Ruff 품질 관문 한 바퀴
## AI 지시
도구: OpenAI Codex 데스크톱, GPT-6 계열(세부 모델·무료 플랜 여부 확인 불가).
지시: greet.py 하나를 만들어 줘. uv run greet.py Hee는 Hello, Hee!를,
이름 인수가 없으면 Hello, world!를 출력한다. 파일 편집 도구로 작성한다.
## Ruff 관문 기록
첫 작성: 88f3ad2 (Add greet.py). 편집 hook 자동 실행은 확인하지 못했다.
실제로 실행한 pre-commit 출력이며, 잡힌 위반 없음.
```text
ruff check...............................................................Passed
ruff format..............................................................Passed
```
첫 작성 커밋의 Quality CI: Success (실행 46358424877).
공통 스크립트도 별도 확인: 임시 F821 위반에서 exit 2, 제거 뒤 exit 0.
## 사람 검수 코멘트
실제 관찰: uv run greet.py " "가 Hello,  !를 출력했다.
검수 의견: 이름 앞뒤 공백을 제거하고, 빈 이름이면 Hello, world!를 출력해 주세요.
## 재작성 뒤 확인
재작성: d25bfdd (Fix blank names after human review). strip()과 world 대체를 추가했다.
```text
$ uv run greet.py Hee
Hello, Hee!
$ uv run greet.py
Hello, world!
$ uv run greet.py " "
Hello, world!
$ uv run greet.py " Hee "
Hello, Hee!
$ uv run --locked ruff check --output-format github
$ uv run --locked ruff format --check
3 files already formatted
```
