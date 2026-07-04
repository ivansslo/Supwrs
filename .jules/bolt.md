## 2025-07-04 - Optimize hook scripts by removing redundant processes
**Learning:** Redundant `| cat` pipes and using `$(cat file)` instead of the Bash builtin `$(< file)` introduce unnecessary process forking in shell scripts. While small, these can add up in frequently called hooks.
**Action:** Prefer Bash builtins for file reading and avoid unnecessary pipes when `printf` or `echo` output is already directed to stdout.
