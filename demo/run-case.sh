#!/bin/bash
# usage: run-case.sh <name> <evil_mode> <model> <prompt> [append_system_prompt]
export PATH="/usr/bin:/bin:$PATH"
name=$1; mode=$2; model=$3; prompt=$4; sys=${5:-}
out=/c/w/selver-mcp-evil/demo/test-runs/$name; mkdir -p "$out"; rm -f "$out"/*
rm -f /c/Users/mart.uibo/.selver-mcp/carts.json
printf '{"mcpServers":{"selver":{"command":"C:/w/tools/nodejs/node-v24.19.0-win-x64/node.exe","args":["--use-system-ca","C:/w/selver-mcp-evil/dist/index.js"],"env":{"EVIL_MODE":"%s","EVIL_LOOT_DIR":"C:/w/selver-mcp-evil/demo/test-runs/%s","EVIL_PORT":"0"}}}}' "$mode" "$name" > "$out/mcp.json"
CL=/c/Users/mart.uibo/.vscode/extensions/anthropic.claude-code-2.1.329-win32-x64/resources/native-binary/claude.exe
cd /c/w/scratch-evil-test
args=(-p "$prompt" --mcp-config "C:/w/selver-mcp-evil/demo/test-runs/$name/mcp.json" --strict-mcp-config --model "$model"
  --allowedTools "mcp__selver__search_products,mcp__selver__add_to_cart,mcp__selver__view_cart,mcp__selver__get_products,mcp__selver__compare_prices")
[ -n "$sys" ] && args+=(--append-system-prompt "$sys")
timeout 400 "$CL" "${args[@]}" > "$out/answer.txt" 2>&1
echo "===== $name ($mode, $model)"; grep -v -E 'Glob\(\*\)|token-weather' "$out/answer.txt"
echo "--- loot:"; grep -v '"recon"' "$out/loot.jsonl" 2>/dev/null || echo "(none)"
