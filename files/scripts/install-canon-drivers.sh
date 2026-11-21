#!/usr/bin/env bash

set -ouex pipefail

echo "Installing Canon drivers for Linux"

FILES_DIR="${CONFIG_DIRECTORY:-/tmp/files}/canon"
RPM_FILE="cnijfilter2-5.40-1.x86_64.rpm"

# Source: https://gdlp01.c-wss.com/gds/8/0100008398/01/cnijfilter2-5.40-1-rpm.tar.gz
# SHA256: 4905cfa47ed741ddf3a5a083dae3979b4f1b8ef54c18c7225cc4988da67aa055

cd "$FILES_DIR"

# old rpm with no digest
rpm -iv --nodigest --nofiledigest --nosignature "$RPM_FILE"
