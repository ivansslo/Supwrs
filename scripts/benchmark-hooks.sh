#!/usr/bin/env bash
set -euo pipefail

# Benchmark for session-start hook
ITERATIONS=100
PLUGIN_ROOT="$(pwd)"

echo "Benchmarking hooks/session-start ($ITERATIONS iterations)..."

# Mock environment for Claude Code
export CLAUDE_PLUGIN_ROOT="$PLUGIN_ROOT"
export COPILOT_CLI=""

start_time=$(date +%s%N)
for _ in $(seq 1 $ITERATIONS); do
    hooks/session-start > /dev/null
done
end_time=$(date +%s%N)

duration=$(( (end_time - start_time) / 1000000 ))
echo "Total time: ${duration}ms"
echo "Average time: $(( duration / ITERATIONS ))ms"

echo "Benchmarking hooks/session-start-codex ($ITERATIONS iterations)..."
start_time=$(date +%s%N)
for _ in $(seq 1 $ITERATIONS); do
    hooks/session-start-codex > /dev/null
done
end_time=$(date +%s%N)

duration=$(( (end_time - start_time) / 1000000 ))
echo "Total time: ${duration}ms"
echo "Average time: $(( duration / ITERATIONS ))ms"
