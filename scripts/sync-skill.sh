#!/usr/bin/env bash
# Downloads the Rozio Web skill that api.rozio.com serves (the Balanced offload
# level) into skills/rozio-web/SKILL.md, and prints whether the file changed.
#
# The skill's source lives in Rozio's server, not in this repo. This script is
# how the plugin's copy follows it. It exits non-zero when the download fails,
# so a scheduled run that cannot reach the server fails loudly.
set -euo pipefail

readonly SKILL_URL="https://api.rozio.com/skills/rozio-web/SKILL.md"
# An explicit user agent: Cloudflare's Browser Integrity Check blocks some
# default library user agents.
readonly USER_AGENT="rozio-web-plugin-sync"

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill_path="${repo_root}/skills/rozio-web/SKILL.md"

download="$(mktemp)"
trap 'rm -f "${download}"' EXIT

status="$(curl -fsSL --proto '=https' -A "${USER_AGENT}" -o "${download}" -w '%{http_code}' "${SKILL_URL}")"

if [[ "${status}" != "200" ]]; then
  echo "sync-skill: ${SKILL_URL} returned HTTP ${status}, expected 200" >&2
  exit 1
fi
if [[ ! -s "${download}" ]]; then
  echo "sync-skill: ${SKILL_URL} returned an empty body" >&2
  exit 1
fi
# A challenge or error page can still arrive as a 200. Only accept a skill file
# whose frontmatter names this skill.
if [[ "$(head -n 1 "${download}")" != "---" ]] || ! grep -qx 'name: rozio-web' "${download}"; then
  echo "sync-skill: ${SKILL_URL} did not return a rozio-web SKILL.md" >&2
  exit 1
fi

if [[ -f "${skill_path}" ]] && cmp -s "${download}" "${skill_path}"; then
  echo "sync-skill: skills/rozio-web/SKILL.md is unchanged"
  exit 0
fi

mkdir -p "$(dirname "${skill_path}")"
cat "${download}" > "${skill_path}"
echo "sync-skill: skills/rozio-web/SKILL.md changed"
