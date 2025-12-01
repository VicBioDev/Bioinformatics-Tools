#!/bin/bash
set -e

# Define variables
SLURM_VERSION="25.11.0"
SLURM_TARBALL="slurm-${SLURM_VERSION}.tar.bz2"
SLURM_URL="https://download.schedmd.com/slurm/${SLURM_TARBALL}"
INSTALL_DIR="/bioinfo/tools/slurm/${SLURM_VERSION}"
MUNGE_DIR="/bioinfo/tools/munge/0.5.17"

# Create installation directory if it doesn't exist (though this script is likely inside it)
mkdir -p "${INSTALL_DIR}"
cd "${INSTALL_DIR}"

# Download Slurm
if [ ! -f "${SLURM_TARBALL}" ]; then
    echo "Downloading Slurm ${SLURM_VERSION}..."
    wget "${SLURM_URL}"
fi

# Extract Slurm
if [ ! -d "slurm-${SLURM_VERSION}" ]; then
    echo "Extracting Slurm..."
    tar -xjf "${SLURM_TARBALL}"
fi

# Configure and Install
cd "slurm-${SLURM_VERSION}"

echo "Configuring Slurm..."
./configure --prefix="${INSTALL_DIR}" --with-munge="${MUNGE_DIR}"

echo "Compiling Slurm..."
make -j$(nproc)

echo "Installing Slurm..."
make install

echo "Slurm ${SLURM_VERSION} installation complete."
