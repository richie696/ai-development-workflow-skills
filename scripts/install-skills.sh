#!/bin/sh
set -eu

OWNER="ai-development-workflow-skills"
MARKER=".managed-by-ai-development-workflow-skills"
SCRIPT_DIR=$(CDPATH= cd -P "$(dirname "$0")" >/dev/null 2>&1 && pwd)
REPO_ROOT=$(CDPATH= cd -P "$SCRIPT_DIR/.." >/dev/null 2>&1 && pwd)
HOME_DIR=${HOME:-}

usage() {
  cat <<'USAGE'
Usage: sh scripts/install-skills.sh [--target LIST] [--dry-run] [--help]

Targets: all, codex, claude-code, opencode, minimax-code, qoder, codebuddy
LIST is comma-separated. Default: all.

Environment overrides (absolute paths):
  AI_SKILLS_AGENTS_DIR      Shared Codex/OpenCode/MiniMax Code/Qoder directory
  AI_SKILLS_CLAUDE_DIR      Claude Code directory
  AI_SKILLS_CODEBUDDY_DIR   CodeBuddy directory
  CODEX_HOME                When set, Codex uses CODEX_HOME/skills
USAGE
}

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 2
}

DRY_RUN=0
TARGETS="all"
while [ "$#" -gt 0 ]; do
  case "$1" in
    --target)
      [ "$#" -ge 2 ] || die "--target requires a comma-separated list"
      TARGETS=$2
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      die "unknown option: $1 (use --help)"
      ;;
  esac
done

[ -n "$HOME_DIR" ] || die "HOME is not set"
TARGETS=$(printf '%s' "$TARGETS" | tr -d '[:space:]')
TARGETS=$(printf '%s' "$TARGETS" | tr '[:upper:]' '[:lower:]')
TARGETS=",${TARGETS},"
ALL=0
case "$TARGETS" in *,all,*) ALL=1 ;; esac

VALID=",all,codex,claude-code,opencode,minimax-code,qoder,codebuddy,"
old_ifs=$IFS
IFS=,
set -- $TARGETS
IFS=$old_ifs
for target in "$@"; do
  [ -n "$target" ] || continue
  case "$VALID" in *,"$target",*) ;; *) die "unsupported target: $target" ;; esac
done

selected() {
  [ "$ALL" -eq 1 ] && return 0
  case "$TARGETS" in *,"$1",*) return 0 ;; esac
  return 1
}

absolute_override() {
  label=$1
  value=$2
  [ -z "$value" ] && return 0
  case "$value" in /*) ;; *) die "$label must be an absolute path: $value" ;; esac
}

AGENTS_ROOT=${AI_SKILLS_AGENTS_DIR:-"$HOME_DIR/.agents/skills"}
CLAUDE_ROOT=${AI_SKILLS_CLAUDE_DIR:-"$HOME_DIR/.claude/skills"}
CODEBUDDY_ROOT=${AI_SKILLS_CODEBUDDY_DIR:-"$HOME_DIR/.codebuddy/skills"}
absolute_override AI_SKILLS_AGENTS_DIR "${AI_SKILLS_AGENTS_DIR:-}"
absolute_override AI_SKILLS_CLAUDE_DIR "${AI_SKILLS_CLAUDE_DIR:-}"
absolute_override AI_SKILLS_CODEBUDDY_DIR "${AI_SKILLS_CODEBUDDY_DIR:-}"
if [ -n "${CODEX_HOME:-}" ]; then
  case "$CODEX_HOME" in /*) CODEX_ROOT="$CODEX_HOME/skills" ;; *) die "CODEX_HOME must be an absolute path" ;; esac
else
  CODEX_ROOT=$AGENTS_ROOT
fi

SKILLS="dev-workflow dev-design-guardrails dev-test-engineering"
for skill in $SKILLS; do
  [ -f "$REPO_ROOT/$skill/SKILL.md" ] || die "missing source Skill: $REPO_ROOT/$skill/SKILL.md"
done

install_one() {
  source_dir=$1
  target_root=$2
  skill=$3
  destination="$target_root/$skill"

  if [ -L "$destination" ]; then
    printf 'SKIP (symlink is not managed): %s\n' "$destination"
    return 0
  fi

  if [ -e "$destination" ]; then
    if [ -f "$destination/$MARKER" ] && [ "$(cat "$destination/$MARKER")" = "$OWNER" ]; then
      if [ "$DRY_RUN" -eq 1 ]; then
        printf 'UPDATE: %s\n' "$destination"
      else
        cp -R "$source_dir/." "$destination/"
        printf '%s\n' "$OWNER" > "$destination/$MARKER"
        printf 'UPDATED: %s\n' "$destination"
      fi
    else
      printf 'SKIP (existing directory is not managed by this repository): %s\n' "$destination"
    fi
    return 0
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    printf 'INSTALL: %s\n' "$destination"
    return 0
  fi

  mkdir -p "$target_root"
  stage=$(mktemp -d "$target_root/.$skill.install.XXXXXX")
  if ! cp -R "$source_dir/." "$stage/"; then
    rm -rf "$stage"
    die "could not copy $skill to temporary staging directory"
  fi
  printf '%s\n' "$OWNER" > "$stage/$MARKER"
  if ! mv "$stage" "$destination"; then
    rm -rf "$stage"
    die "could not move staged Skill into $destination"
  fi
  printf 'INSTALLED: %s\n' "$destination"
}

NEED_SHARED=0
for tool in opencode minimax-code qoder; do
  if selected "$tool"; then NEED_SHARED=1; fi
done

if [ "$NEED_SHARED" -eq 1 ]; then
  for skill in $SKILLS; do install_one "$REPO_ROOT/$skill" "$AGENTS_ROOT" "$skill"; done
fi

if selected codex; then
  if [ "$CODEX_ROOT" != "$AGENTS_ROOT" ]; then
    for skill in $SKILLS; do install_one "$REPO_ROOT/$skill" "$CODEX_ROOT" "$skill"; done
  elif [ "$NEED_SHARED" -eq 0 ]; then
    for skill in $SKILLS; do install_one "$REPO_ROOT/$skill" "$AGENTS_ROOT" "$skill"; done
  fi
fi

if selected claude-code; then
  for skill in $SKILLS; do install_one "$REPO_ROOT/$skill" "$CLAUDE_ROOT" "$skill"; done
fi

if selected codebuddy; then
  for skill in $SKILLS; do install_one "$REPO_ROOT/$skill" "$CODEBUDDY_ROOT" "$skill"; done
fi

if [ "$DRY_RUN" -eq 1 ]; then
  printf 'Dry run complete; no files were changed.\n'
else
  printf 'Installation complete. Restart or refresh the target agents if needed.\n'
fi
