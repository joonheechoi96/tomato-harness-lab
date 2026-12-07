#!/usr/bin/env bash
# PreToolUse 훅(Bash): 현재 브랜치가 main · develop 일 때 git commit 을 막는다.
# 근거: docs/conventions/git.md — 「main · develop 에는 직접 커밋하지 않는다. 변경은 PR 로만 들어간다.」
# stdin 의 훅 입력(JSON)에서 명령과 작업 폴더를 꺼낸다(jq 가 없어 node 로 읽는다).
set -u

INPUT="$(cat)"

# 1줄째: git commit 이 들어 있으면 yes, 2줄째: 훅 입력의 cwd
PARSED="$(printf '%s' "$INPUT" | node -e '
let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{
  let cmd="",cwd="";
  try{const j=JSON.parse(s);cmd=String(j.tool_input?.command??"");cwd=String(j.cwd??"")}catch{}
  // git 과 commit 사이의 전역 옵션(-C 경로, -c 키=값, --no-pager 등)도 허용한다
  const re=/(^|[\s;&|(])git(\s+(-[Cc]\s+\S+|--?[\w-]+(=\S+)?))*\s+commit(\s|$)/;
  process.stdout.write((re.test(cmd)?"yes":"no")+"\n"+cwd);
})')"

IS_COMMIT="$(printf '%s\n' "$PARSED" | sed -n 1p)"
CWD="$(printf '%s\n' "$PARSED" | sed -n 2p)"
[ "$IS_COMMIT" = "yes" ] || exit 0

DIR="${CWD:-${CLAUDE_PROJECT_DIR:-$(pwd)}}"
# symbolic-ref 는 첫 커밋 전에도 브랜치 이름을 주고, detached HEAD 면 빈 값이다
BRANCH="$(git -C "$DIR" symbolic-ref --short -q HEAD 2>/dev/null || true)"

case "$BRANCH" in
  main|develop)
    echo "현재 브랜치($BRANCH)에는 직접 커밋할 수 없습니다. docs/conventions/git.md 규칙: main · develop 에는 직접 커밋하지 않고 PR 로만 반영합니다. develop 에서 feature/<이름> 브랜치를 만든 뒤 커밋하세요." >&2
    exit 2
    ;;
esac

exit 0
