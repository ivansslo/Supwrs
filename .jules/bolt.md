## 2026-06-25 - Bash Hook Optimizations
**Learning:** In performance-critical Bash hooks (like SessionStart which runs every time an agent starts), external process forks like `cat` can be significant. Using Bash builtins like `$(< file)` to read files and removing redundant pipes (e.g., `command | cat`) measurably reduces execution time by avoiding subshell forks.
**Action:** Prefer `$(< file)` for file reading and avoid unnecessary pipes in all hook and startup scripts.
