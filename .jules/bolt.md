## 2025-05-14 - [Bash Builtin Optimization for Hooks]
**Learning:** Replacing external `cat` process forks with Bash builtin `$(< file)` and removing redundant pipes in session hooks significantly reduces execution time (from ~40ms to ~10ms per run).
**Action:** Always prefer Bash builtins for file reading and avoid unnecessary pipes in performance-critical paths like session start hooks.
