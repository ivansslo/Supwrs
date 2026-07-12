## 2025-05-14 - [Bash Process Fork Optimization]
**Learning:** Avoiding external `cat` process forks in favor of Bash builtins (`$(< file)`) and removing redundant pipes (like `| cat`) significantly reduces execution time for high-frequency scripts like session hooks. It also avoids potential issues with large variable expansion in heredocs in some Bash versions.
**Action:** Always prefer `$(< file)` for reading file contents into variables and audit pipes for "Useless Use of Cat" (UUOC) patterns.
