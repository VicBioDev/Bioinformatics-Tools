#!/bin/bash
set -e

# Directory containing this script and the tarball
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARBALL="$BASE_DIR/munge-0.5.17.tar.xz"
INSTALL_PREFIX="$BASE_DIR"

echo "Starting installation of Munge 0.5.17..."

# Check if tarball exists
if [ ! -f "$TARBALL" ]; then
    echo "Error: Tarball $TARBALL not found."
    exit 1
fi

# Extract
echo "Extracting $TARBALL..."
tar -xJf "$TARBALL" -C "$BASE_DIR"

# Enter source directory
SRC_DIR="$BASE_DIR/munge-0.5.17"
if [ ! -d "$SRC_DIR" ]; then
    echo "Error: Source directory $SRC_DIR not found after extraction."
    exit 1
fi

cd "$SRC_DIR"

# Configure
echo "Configuring..."
./configure --prefix="$INSTALL_PREFIX"

# Compile
echo "Compiling..."
make -j$(nproc)

# Install
echo "Installing..."
make install

echo "Installation complete."
echo "Binaries are in $INSTALL_PREFIX/bin"
echo "Libraries are in $INSTALL_PREFIX/lib"
