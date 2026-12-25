#!/bin/sh
# Vault Memory hook for Claude Code. Generated; do not edit.
#
# Usage: vault-hook.sh <event>
# Runs the same vault-go hook runner the installer registers, as the `claude` adapter. A hook must
# never hold up or fail its client: without Bun, or before the runtime is ready, it answers at once and exits 0.

event=${1:-}
version='0.52.2'

# The answer that means "no action" to this client.
idle() {
  case "$event" in
    context | session-init) printf '%s\n' '{"continue":true,"suppressOutput":true}' ;;
    *) printf '%s\n' '{"continue":true,"suppressOutput":true}' ;;
  esac
  exit 0
}

# At session start, says what is missing: in the client when it shows hook messages, else on stderr.
explain() {
  [ "$event" = context ] || idle
  case "${VAULT_GO_LANG:-${LC_ALL:-${LC_MESSAGES:-${LANG:-pt}}}}" in
    [pP][tT]* | C | C.* | POSIX) lang=pt ;;
    [eE][sS]*) lang=es ;;
    *) lang=en ;;
  esac
  case "$1-$lang" in
    bun-pt) printf '%s\n' '{"continue":true,"suppressOutput":true,"systemMessage":"Vault Memory: o Bun não foi encontrado e nada está sendo capturado. Instale com: curl -fsSL https://bun.com/install | bash e reinicie este cliente."}' ;;
    bun-en) printf '%s\n' '{"continue":true,"suppressOutput":true,"systemMessage":"Vault Memory: Bun was not found, so nothing is being captured. Install it with: curl -fsSL https://bun.com/install | bash and restart this client."}' ;;
    bun-es) printf '%s\n' '{"continue":true,"suppressOutput":true,"systemMessage":"Vault Memory: no se encontró Bun y no se está capturando nada. Instálalo con: curl -fsSL https://bun.com/install | bash y reinicia este cliente."}' ;;
    runtime-pt) printf '%s\n' '{"continue":true,"suppressOutput":true,"systemMessage":"Vault Memory: preparando o primeiro uso em segundo plano. A captura começa em instantes; o contexto, na próxima sessão."}' ;;
    runtime-en) printf '%s\n' '{"continue":true,"suppressOutput":true,"systemMessage":"Vault Memory: preparing the first use in the background. Capture starts shortly; context, in the next session."}' ;;
    runtime-es) printf '%s\n' '{"continue":true,"suppressOutput":true,"systemMessage":"Vault Memory: preparando el primer uso en segundo plano. La captura empieza en breve; el contexto, en la próxima sesión."}' ;;
  esac
  exit 0
}

case "$event" in
  setup | context | session-init | file-context | observation | summarize | session-end) ;;
  *) exit 0 ;;
esac

# Another client that loads this package would record under the wrong name.
[ -z "${GROK_HOOK_EVENT:-}" ] || idle
[ -n "${CLAUDECODE:-}" ] || idle
# The vault-go installer already registered its own hooks in this client: one capture is enough.
if grep -Eq "hook-runner\.js[^ ]* claude " "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/settings.json" 2>/dev/null; then idle; fi

case "${HOME:-}" in /*) ;; *) idle ;; esac
vault_home=${VAULT_GO_HOME:-${MEMVAULT_CONFIG_DIR:-${MEMVAULT_HOME:-$HOME/.memvault}}}
case "$vault_home" in /*) ;; *) vault_home=$PWD/$vault_home ;; esac

# Relative PATH entries and node_modules/.bin belong to the open project, so a bun there is not used.
find_bun() {
  old_ifs=$IFS
  IFS=:
  set -f
  for dir in ${PATH:-} "${BUN_INSTALL:+$BUN_INSTALL/bin}" "$HOME/.bun/bin"; do
    case "$dir" in
      */node_modules/.bin | */node_modules/.bin/) continue ;;
      /*) if [ -f "$dir/bun" ] && [ -x "$dir/bun" ]; then bun=$dir/bun; break; fi ;;
    esac
  done
  set +f
  IFS=$old_ifs
}
bun=
find_bun
[ -n "$bun" ] || explain bun

# Bun runs with this empty config and no .env files, never with those of the open project.
if [ ! -f "$vault_home/bunfig.toml" ]; then
  (umask 077 && mkdir -p "$vault_home" && printf '%s\n' "# Managed by vault-go: hooks run Bun with this empty config instead of the project's bunfig.toml." > "$vault_home/bunfig.toml") 2>/dev/null || idle
fi

runner=$vault_home/local-runtime/dist/hook-runner.js
if [ -f "$runner" ]; then
  exec "$bun" --no-env-file "--config=$vault_home/bunfig.toml" "$runner" claude "$event"
fi

# First use: the pinned release prepares the runtime in the background, so no session waits for a download.
if [ "$event" = context ]; then
  (
    cd "$vault_home" || exit 0
    if command -v setsid >/dev/null 2>&1; then detach="setsid"; else detach="nohup"; fi
    VAULT_GO_HOME=$vault_home "$detach" "$bun" x --bun "vault-go@$version" local start </dev/null >/dev/null 2>&1 &
  )
fi
explain runtime
