# dotfiles-editor

nvim · yazi

## 安装 / 重建软链

在仓库根目录执行（路径无关，仓库放哪都行）：

```bash
./install.sh
```

仓库里的 `nvim/`、`yazi/` 会整体软链到 `~/.config/`，之后编辑仓库文件即等于改生效配置。

幂等：已存在的软链打印 `ok`，目标位置是真目录则打印 `skip`（不会覆盖）。

## 为什么没有 MacConfig / DebianConfig

nvim 和 yazi 两台机器跑的是同一份配置，平台差异都在文件内处理，没有整份因系统而异的文件：

- `nvim/lua/config/options.lua` 用 `vim.fn.has("mac")` 分支 macOS 选项
- `yazi/init.lua` 同时兼容 `/Users/soc` 与 `/home/soc`
- `yazi/plugins/heic.yazi` 按 OS 选 `sips`（macOS）或 `magick/convert`（Linux）

所以这里保持单份共享；新增平台差异时优先在文件内加分支，不要拆成两套目录。

## 撤销

```bash
rm ~/.config/{nvim,yazi}
```
