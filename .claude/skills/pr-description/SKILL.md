---
name: pr-description
description: 팀 Git 규칙(docs/conventions/git.md)에 맞춰 PR 설명을 대상 브랜치 · 무엇을 · 왜 · 테스트 · 위험 5개 절로 쓴다. 바뀐 파일을 세어 PR 제목의 scope 도 고른다. PR 설명 · PR 본문 · PR 을 올려 달라는 요청이 오면 이 스킬을 따른다.
---

# 팀 규칙으로 PR 설명 쓰기

규칙의 원본은 `docs/conventions/git.md` 다. PR 방향 · 크기 · 설명 절 · scope 세는 법은 이 스킬에 옮겨 적지 않는다. **매번 git.md 를 다시 읽고** 그 내용대로 판단한다.

## 순서

### 1. 규칙을 읽는다

- `docs/conventions/git.md` 의 「커밋」 · 「PR」 · 「승인 조건」 절을 읽는다.

### 2. 대상 브랜치를 정한다

- `git rev-parse --abbrev-ref HEAD` 로 현재 브랜치를 본다.
- git.md 의 PR 방향 규칙으로 대상 브랜치를 정한다(`feature/<이름>` → `develop`).
- 현재 브랜치가 규칙의 형식이 아니거나 `main` 으로 가야 하는 경우면 조용히 정하지 말고 사용자에게 묻는다.

### 3. 변경을 모은다

- `git log --oneline <대상>..HEAD` 로 커밋 목록을 본다.
- `git -c core.quotePath=false diff --name-only <대상>...HEAD` 로 바뀐 파일을, `git diff <대상>...HEAD` 로 내용을 읽는다.
- git.md 의 PR 크기 규칙(기능 1개 + 그 기능의 테스트 + 문서)을 넘으면 PR 을 나누자고 제안한다.

### 4. 제목의 scope 를 고른다

- 3 의 파일 목록을 git.md 「커밋」 절의 **세는 법**대로 분류해 가장 많은 scope 하나를 고른다. 생략 규칙도 git.md 를 따른다.
- 동률이거나 판단이 안 되면 후보와 개수를 보여 주고 사용자에게 묻는다.
- 제목은 커밋과 같은 `type(scope): 설명` 형식으로 쓴다.

### 5. 설명을 쓴다

git.md 가 정한 5개 절을 이 순서 그대로 쓴다. 절을 빼거나 더하지 않는다. 쓸 내용이 없는 절은 「없음」과 이유를 적는다.

```markdown
## 대상 브랜치
feature/<이름> → develop

## 무엇을
- 바뀐 동작을 사용자 · 호출자 입장에서 적는다. 파일 목록을 나열하지 않는다.

## 왜
- 요청 · 버그 · 회의 결정 등 근거. 이슈 · docs/bugs/ 기록이 있으면 경로를 단다.

## 테스트
- 더하거나 고친 테스트(클래스 · 메서드 이름)
- 실행한 명령과 결과 (예: `./gradlew test` 통과)
- 손으로 확인한 것이 있으면 그 절차

## 위험
- 영향 범위: 같이 바뀌는 곳 (예: Due 판정을 바꾸면 메일과 화면이 함께 바뀜 — docs/architecture.md)
- 되돌리는 법 · 리뷰어가 특히 볼 곳
```

- 「테스트」 절에는 실제로 돌린 결과만 쓴다. 돌리지 않았으면 「미실행」이라고 쓴다. git.md 의 승인 조건(`./gradlew test` 통과)을 아직 못 채웠으면 「위험」에도 적는다.
- 끝에 아래 줄을 붙인다.

  ```
  🤖 Generated with [Claude Code](https://claude.com/claude-code)
  ```

### 6. 확인받는다

- 제목 · 설명을 보여 주고 확인을 받는다.
- PR 을 실제로 여는 것(`gh pr create --base <대상>`)과 push 는 사용자가 요청할 때만 한다. 머지는 하지 않는다.
