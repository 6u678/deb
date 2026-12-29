# backup-deb（备用Deb · Sileo/APT 源）

个人 iOS 越狱 deb 包备份源，供 Sileo 添加后直接下载安装。

## Sileo 添加源

源地址：

```
https://raw.githubusercontent.com/6u678/backup-deb/main/
```

操作：Sileo → 底部「Sources（软件源）」→ 右上角 **+** → 粘贴上面地址 → 添加，等待刷新完成。

## 目录结构

| 路径 | 说明 |
|---|---|
| `debs/` | deb 安装包 |
| `Packages` | 包索引（dpkg-scanpackages 生成） |
| `Packages.gz` / `Packages.bz2` | 压缩索引 |
| `Release` | 源元信息 |
| `update-index.sh` | 新增/替换 deb 后重新生成索引的脚本 |

## 新增 deb 后更新索引

把 deb 放进 `debs/`，在仓库根目录执行：

```sh
./update-index.sh
git add -A && git commit -m "update index" && git push
```
