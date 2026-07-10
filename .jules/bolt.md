## 2025-05-15 - [Process Forking in Shell Hooks]
**Learning:** External process forks (like `cat`) in shell scripts that run frequently (e.g., at every session start) create measurable latency. Bash builtins like `$(< file)` are significantly more efficient (over 70% faster in this environment).
**Action:** Always prefer Bash builtins and avoid redundant pipes in performance-critical shell scripts. Use `if ! var=$(< file 2>/dev/null); then ...; fi` for robust error handling.
