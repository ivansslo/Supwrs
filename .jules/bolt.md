## 2026-07-05 - Optimize Session Start Hooks by Reducing Process Forks
**Learning:** Process forking in shell scripts, especially within loops or scripts that run frequently (like session hooks), can add measurable overhead. Bash builtins like $(< file) and avoiding redundant pipes (like `| cat`) significantly reduce this overhead.
**Action:** Always look for $(cat file) and unnecessary pipes in performance-critical shell scripts and replace them with more efficient Bash-native constructs.
