# deb（Sileo 源显示名：备份）

个人 iOS 越狱 deb 包备份源，供 Sileo 添加后直接下载安装。
仓库地址名只能用英文/数字符号（`deb`），Sileo 里显示的源名称为中文「备份」。

## Sileo 添加源

短地址（GitHub Pages，推荐）：

```
https://6u678.github.io/deb/
```

备用 raw 地址：

```
https://raw.githubusercontent.com/6u678/deb/main/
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

## 自己管理（手机网页）

仓库文件的增删在浏览器里操作（GitHub 官方 App 不支持上传/删除文件）：

1. 浏览器打开 github.com 登录（账号 6u678）→ 进入 `deb` → `debs/`；
2. 点进某个 deb → 右上角 🗑️ 删除；或用上传入口放入新 deb；
3. 提交 Commit。

`debs/` 一有变动，GitHub Actions（`.github/workflows/update-index.yml`）会自动重跑 `update-index.sh`，重新生成 `Packages / Packages.gz / Packages.bz2 / Release` 并提交回仓库，约 1 分钟后 Sileo 下拉刷新即可看到变化，无需手动重建索引。

> 注意：从源里删包只是以后装不到，手机上已安装的插件仍需在 Sileo 内对应插件页面卸载/移除。

## 命令行重建索引（备用）

把 deb 放进 `debs/`，在仓库根目录执行：

```sh
./update-index.sh
git add -A && git commit -m "update index" && git push
```
