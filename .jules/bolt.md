
## 2025-05-14 - [Session Start Optimization]
**Learning:** Replacing `$(cat file)` with the Bash builtin `$(< file)` and removing redundant pipes (e.g., `| cat`) in frequently called hook scripts significantly reduces execution time by avoiding unnecessary process forking. In this codebase, it reduced session-start hook latency by ~75% (from 43ms to 10ms per run).
**Action:** Always prefer Bash builtins for file reading and avoid redundant pipes in performance-sensitive shell scripts.
