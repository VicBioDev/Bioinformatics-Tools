# Bioinformatics Tools Management

This project aims to manage and install bioinformatics tools for the current server while maintaining a code repository structure that allows for fast deployment in other environments.

## Goals
- Install necessary tools on the current server.
- Sync tool configurations and installation scripts to GitHub.
- Enable rapid deployment of bioinformatics tools in various Linux environments (primarily Debian and RedHat based distributions).

## Directory Structure
The tools are organized using the following structure:

```
[software_name]/
├── [version]/
│   └── install.sh    # Script to build/deploy/install this specific version
├── install.sh        # Master script to select and install specific versions
└── readme.md         # Introduction to the software tool
```

### Rules
- **Software Name**: Must be all lowercase (e.g., `samtools`, `bcl-convert`).
- **Version**: Direct version number (e.g., `1.19`, `4.4.6`).
- **Scripts**:
    - Each version directory **MUST** contain an `install.sh` for that specific version.
    - The software root directory **MUST** contain a `readme.md` and a master `install.sh`.
- **Gitignore**: Each software directory **MUST** contain a `.gitignore` to exclude downloaded archives and compiled binaries.

## Usage
To install a specific tool version, navigate to its directory and run the installation script:

```bash
cd [software_name]/[version]
./install.sh
```

To use the master installer (if implemented for the tool):
```bash
cd [software_name]
./install.sh
```
