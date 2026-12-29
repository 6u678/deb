#!/bin/sh
# 重新生成 APT 源索引：扫描 debs/ 下的 deb，生成 Packages / 压缩包与带校验和的 Release
set -e
cd "$(dirname "$0")"

dpkg-scanpackages -m debs /dev/null > Packages
gzip -kf Packages
bzip2 -kf Packages

calc() {
    f="$1"
    sz=$(stat -c%s "$f")
    cs=$(sha256sum "$f" | cut -d' ' -f1)
    echo " $cs $sz $f"
}

{
    echo "Origin: 6u678"
    echo "Label: backup-deb"
    echo "Suite: stable"
    echo "Version: 1.0"
    echo "Codename: main"
    echo "Architectures: iphoneos-arm64 iphoneos-arm64e"
    echo "Components: main"
    echo "Description: 备用Deb 个人 Sileo/APT 源"
    echo ""
    echo "Checksums-SHA256:"
    calc Packages
    calc Packages.gz
    calc Packages.bz2
} > Release

echo "索引已生成：Packages / Packages.gz / Packages.bz2 / Release"
