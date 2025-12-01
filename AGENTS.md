# Instructions for AI Agents

You are an AI assistant helping to manage this bioinformatics tools repository. Your goal is to assist in adding new tools, updating existing ones, and ensuring the repository structure is maintained.

## Project Context
- **Goal**: Manage bioinfo tools for the current server and allow easy deployment to other Linux environments (Debian/RedHat).
- **Repo**: Acts as both a local installation manager and a git repository.

## Structure Guidelines
When asked to add a new tool or version, you **MUST** follow this structure:

1.  **Directory Name**: Use the software name in **all lowercase**.
2.  **Version Directory**: Create a subdirectory for the specific version number.
3.  **Installation Script**:
    -   Create `[software]/[version]/install.sh`.
    -   This script should handle the download, build, and installation of that specific version.
    -   Ensure the script is executable (`chmod +x`).
    -   Consider dependencies and environment differences (Debian vs RHEL) where possible.
4.  **Tool Documentation**:
    -   Create `[software]/readme.md` describing the tool.
    -   Create `[software]/install.sh` (master installer) that can help select and install versions.
5.  **Gitignore**:
    -   Create `[software]/.gitignore` to exclude large files, binaries, and source tarballs.


## Best Practices
-   **Idempotency**: Installation scripts should ideally be idempotent (safe to run multiple times).
-   **Dependencies**: Check for required system libraries and try to install them or warn the user.
-   **Environment Modules**: If the system uses Environment Modules (e.g., Lmod), consider generating modulefiles (optional but good practice).
