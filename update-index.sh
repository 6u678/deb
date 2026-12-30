#!/bin/sh
# 重新生成 APT 源索引：扫描 debs/ 下的 deb，生成 Packages / 压缩包与带校验和的 Release
set -e
cd "$(dirname "$0")"

dpkg-scanpackages -m debs /dev/null > Packages

# 显示名一律用上传时的原始文件名（去掉 .deb 后缀），不采用 deb 内部 control 的 Name
awk -v RS='\n\n' '
{
  stem=""; n=split($0, lines, "\n"); nameDone=0
  for (i=1; i<=n; i++) {
    if (lines[i] ~ /^Filename: /) {
      fn=substr(lines[i], 11)
      sub(/^.*\//, "", fn)
      stem=fn; sub(/\.deb$/, "", stem)
    }
  }
  if (stem=="") { printf "%s\n\n", $0; next }
  for (i=1; i<=n; i++) {
    if (lines[i] ~ /^Name: /) { lines[i]="Name: " stem; nameDone=1 }
  }
  if (!nameDone) { lines[n+1]="Name: " stem }
  out=""; m=0
  for (i in lines) { m++ }
  for (i=1; i<=m; i++) out=out lines[i] (i<m?"\n":"")
  printf "%s\n\n", out
}' Packages > Packages.tmp && mv Packages.tmp Packages

gzip -kf Packages
bzip2 -kf Packages

calc() {
    f="$1"
    sz=$(stat -c%s "$f")
    cs=$(sha256sum "$f" | cut -d' ' -f1)
    echo " $cs $sz $f"
}

{
    echo "Origin: 青鸢"
    echo "Label: 青鸢"
    echo "Suite: stable"
    echo "Version: 1.0"
    echo "Codename: main"
    echo "Architectures: iphoneos-arm64 iphoneos-arm64e"
    echo "Components: main"
    echo "Description: 青鸢 · 个人 Sileo/APT 源"
    echo "Icon: https://6u678.github.io/deb/CydiaIcon.png"
    echo ""
    echo "Checksums-SHA256:"
    calc Packages
    calc Packages.gz
    calc Packages.bz2
} > Release

echo "索引已生成：Packages / Packages.gz / Packages.bz2 / Release"
