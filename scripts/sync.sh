#!/usr/bin/env bash
# 无界面设备上的笔记同步：拉取 → 提交本地改动 → 推送。
# 遇到冲突时不强推，只记日志退出，交给人手工处理。
set -uo pipefail
cd "$(dirname "$0")/.."

exec 9>"${XDG_RUNTIME_DIR:-/tmp}/security-learning-sync.lock"
flock -n 9 || exit 0   # 上一轮还没跑完就跳过

log() { echo "[$(date '+%F %T')] $*"; }

if [ -d .git/rebase-merge ] || [ -d .git/rebase-apply ] || [ -f .git/MERGE_HEAD ]; then
  log "有未解决的 rebase/merge，跳过同步，请手工处理"; exit 1
fi

git add -A
if ! git diff --cached --quiet; then
  git commit -q -m "vault backup: $(date '+%F %T') ($(hostname))" && log "已提交本地改动"
fi

if ! timeout 60 git pull -q --rebase; then
  git rebase --abort 2>/dev/null
  log "pull 失败或有冲突，已中止 rebase，请手工处理"; exit 1
fi

if [ -n "$(git log '@{u}..' --oneline 2>/dev/null)" ]; then
  timeout 60 git push -q && log "已推送" || { log "push 失败"; exit 1; }
fi
