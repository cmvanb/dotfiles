#!/usr/bin/env bash
# Succeed when no OpenCode agent or background job (shell, subagent) is running.
# Empty output from a stopped or missing OpenCode counts as idle.
active=$(opencode api get /api/session/active | jq '.data | length')
jobs=$(opencode api get /api/experimental/job --param status=running | jq '.data | length')
(( ${active:-0} + ${jobs:-0} == 0 ))
