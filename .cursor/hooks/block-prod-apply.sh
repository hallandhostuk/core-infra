#!/usr/bin/env bash
# Deterministic guard: agents must not apply or destroy infrastructure.
# Humans who intend to apply should run Terraform outside the agent shell,
# or the hook matcher will still see the command if invoked here.
set -euo pipefail

input="$(cat || true)"
cmd="$(printf '%s' "${input}" | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get("command") or d.get("tool_input",{}).get("command") or "")' 2>/dev/null || true)"

if printf '%s' "${cmd}" | grep -Eq '(^|[[:space:];|&])(terraform|tofu)[[:space:]]+(apply|destroy)([[:space:]]|$)'; then
  printf '%s\n' '{"permission":"deny","userMessage":"terraform/tofu apply and destroy are blocked in agent sessions. A human runs production apply outside the agent.","agentMessage":"Blocked by mail-infra SDLC hook: no terraform apply/destroy."}'
  exit 0
fi

printf '%s\n' '{"permission":"allow"}'
