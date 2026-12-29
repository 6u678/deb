#!/bin/sh
# 重新生成 APT 源索引：扫描 debs/ 下的 deb，生成 Packages / 压缩包与 Release
set -e
cd "$(dirname "$0")"

dpkg-scanpackages debs /dev/null > Packages
gzip -kf Packages
bzip2 -kf Packages

cat > Release <<'REL'
Origin: 6u678
Label: backup-deb
Suite: stable
Version: 1.0
Codename: main
Architectures: iphoneos-arm64 iphoneos-arm64e
Components: main
Description: 备用Deb 个人 Sileo/APT 源
REL

echo "索引已生成：Packages / Packages.gz / Packages.bz2 / Release"
