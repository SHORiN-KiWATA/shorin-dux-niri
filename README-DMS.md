# Shorin DMS Niri 使用方法

## 可以查阅的文档

- ArchWiki: <https://wiki.archlinux.org/title/Main_page>
- DMS Wiki: <https://duxlabs.dev/>
- Niri Wiki: <https://github.com/niri-wm/niri/wiki>
- ShorinArch: <https://shorin.xyz/wiki>
- Shorin 一键配置脚本: <https://shorin.xyz/wiki/archsetup>
- Shorin的Arch交流Q群：130515298

## 常见问题

如果出现了两个任务栏，可以运行以下命令关掉：

```bash
systemctl --user disable --now dms
```

如果出现网络问题，可以进行以下操作更换 WiFi 后端：

```bash
sudo rm /etc/NetworkManager/conf.d/iwd.conf
sudo systemctl restart NetworkManager
```

新安装的桌面在电脑挂起前会先锁屏，合上盖子时也会先锁屏。不需要时，可以在 DMS 设置的 `电源和电池` → `电源和睡眠` 里关闭 `挂起前锁屏`。`shorindms update` 不会改变这个设置。如果是以前安装的桌面，可以在同一个地方打开。

## 重要工具

`shorindms` 命令可以对 Shorin DMS 桌面进行 `init` 初始化、`update` 更新、`remove` 移除等操作。操作前都会备份配置文件到 `~/.cache` 下，如果你有东西被意外覆盖可以去找回。`init` 替换了你原来的配置文件时，会在最后显示备份的位置。无法备份的文件会保持原样，并在最后列出来。只保留最近两次的备份。中途停下时，备份的文件夹名以 `-unfinished` 结尾，不会自动删除，里面的文件不需要时可以自己删掉。详情看 `shorindms` 命令的帮助信息。

## AI 助手

### LiteMiyu

<https://github.com/miyu-agent/litemiyu>

LiteMiyu 是我做的 AI 助手，已集成进终端，终端打字直接无缝对话。LiteMiyu 不自带模型，第一次使用要先配置一家供应商，推荐使用 [Deepseek 的 API服务](https://platform.deepseek.com/usage)，如果想要白嫖 AI 额度可以看[这篇文章](https://github.com/SHORiN-KiWATA/Shorin-ArchLinux-Guide/blob/main/wiki/%E6%B4%BB%E7%94%A8AI.md#%E5%93%AA%E9%87%8C%E6%9C%89%E4%BE%BF%E5%AE%9C%E5%A5%BD%E7%94%A8%E7%9A%84-ai)  。如果有问题可以先向 AI 助手寻求帮助。

- 运行 `litemiyu` 进入全屏的 TUI
- 运行 `litemiyu config` 进行自定义配置，支持自定义提示词、供应商、模型

#### 卸载

想移除 LiteMiyu 的话运行下面的命令：

```bash
# 先移除和终端的集成
litemiyu shellhook uninstall --shell fish

# 然后删除包
yay -Rns litemiyu-bin
```

## 重要按键

| 按键 | 作用 |
|---|---|
| `Super+Shift+/` | 打开按键教程 |
| `Super+T` | 打开终端 |
| `Super+E` | 打开文档管理器 |
| `Super+Z` | 开始菜单 |
| `Super+Q` | 关闭窗口 |
| `Super+R` | 按预设切换宽度 |
| `Super+F` | 最大化 |
| `Super+Alt+F` | 全屏 |
| `Super+G` / `Super+O` | 切换 overview（在 overview 的时候可以左键移动窗口，滚轮上下切换工作区） |
| `Super+Alt+A` | 截图（或者用 `PrintScreen` 键） |
| `Super+Alt+V` | 开关剪贴板 |
| `Super+V` | 切换浮动窗口 |
| `Super+N` | 切换浮动窗口聚焦 |
| `Super+H` / `Super+L` | 左右切换聚焦 |
| `Super+U` / `Super+I` | 上下切换工作区 |
| `Super+右键` | 调整窗口大小 |
| `Super+左键` | 移动窗口 |
| `Super+滚轮` | 左右切换聚焦 |
| `Super+Shift+滚轮` | 上下切换工作区 |
| `Super+A` / `Super+D` | 左右移动窗口（合并列） |
| `Super+Shift+F10` | 下载随机动漫壁纸 |

所有的键位都可以在 `~/.config/niri/dms/binds.kdl` 里找到。

## 需要手动完成的设置

### 1. Overview 壁纸

1. 按 `Super+F2` 打开 DMS 设置。也可以按 `Super+Z` 打开程序菜单，再打开 `设置`。
2. 进入 `外观` → `壁纸`，选择 `自定义`，点击 `浏览`，选择 `~/Pictures/Wallpapers` 文件夹，然后点击一张壁纸。我在这个文件夹里存放了几张，可以直接使用。
3. 回到 `外观`，向下滚动，开启 `模糊层`。这是 overview 的模糊壁纸，`Super+G` 或者 `Super+O` 打开 overview 就可以看到。`壁纸` 页面里的 `在概览中启用模糊` 是另一个功能，这里不需要开启。

### 2. 颜色跟随壁纸变化（GTK 主题和 Qt 主题）

在 DMS 设置里进入 `外观` → `主题和颜色`，选择 `壁纸`，然后在 `Matugen 调色板` 里选择一个自己喜欢的配色方案。

### 3. Firefox 颜色同步

打开 Firefox 之后进入扩展页面，我预装好了 pywalfox 扩展，点进 pywalfox 扩展的页面点击右上角的 fetch。

### 4. VSCode 颜色同步

在 VSCode 里安装 DMS 主题扩展，然后把主题改成 DankShell，再重新更换一次壁纸。

## 窗口背景模糊（blur）

blur 已经在 26.04 实现。我准备了一个预设的 blur 配置，默认已经启用。如果不需要，可以在 `~/.config/niri/config.kdl` 的末尾注释掉 `include "blur.kdl"` 这一行，或者在各个支持 blur 的软件的配置文件里调整。

## 关于文档管理器

有两个，一个是 nautilus（图标是蓝色柜子的那个），一个是 thunar，主要用 thunar。装两个是因为 Niri 的录屏依赖 xdg-desktop-portal-gnome，而这个 portal 会依赖 nautilus，装都装了，我就把 nautilus 的功能都补全了，也不占什么硬盘资源。

## 输入法

- `Super+空格` 切换输入法。第一次使用输入法有可能无法使用，`Mod+F1` 开关一下输入法可以解决。
- 切换为中文后，按左边或右边的 `Shift` 可以在中文和英文之间切换。输入时按下 `F4` 可以打开菜单。
- 使用 `fcitx5-configtool` 命令或者打开应用菜单里的「fcitx5 配置」可以对输入法进行细节配置。
- 如果输入法出现异常，[看这个页面](https://github.com/SHORiN-KiWATA/Shorin-ArchLinux-Guide/wiki/%E4%B8%AD%E6%96%87%E8%BE%93%E5%85%A5%E6%B3%95)，通常能解决问题，如果无法解决可以在交流群询问。

### 输入法 AI 大模型联想词

<https://github.com/SHORiN-KiWATA/rime-llm-translator>

我自制了 `rime-llm-translator` 功能，给输入法接入 AI 进行拼音联想，还可以在输入法直接跟 AI 聊天。你可以试试打一些拼音然后输入 `vv` 呼叫 AI 进行处理，还可以试试 `call:随便什么指令`。我事先准备的免费模型效果和额度都一般，你可以运行 `rime-llm-config` 命令配置你自己的 AI。

#### 移除该功能

可以按照如下步骤删除 rime-llm-translator。

1. 删除 `~/.local/share/fcitx5/rime/rime.lua` 中的这一行：

    ```lua
    llm_translator = require("llm_translator")
    ```

2. 删除 `~/.local/share/fcitx5/rime/rime_ice.custom.yaml` 中的三条 patch：

    ```yaml
      # 1. 扩充允许输入的字符集：允许在拼音中直接输入指定的标点符号，阻止其直接上屏
      "speller/alphabet": "zyxwvutsrqponmlkjihgfedcba.,?'!:<>\\/"
      # 2. 将 Lua AI 脚本 (llm_translator) 强行插入到处理列表的第 0 位之前
      "engine/translators/@before 0": lua_translator@llm_translator
      # 3. 定义正则捕获规则：把输入当成不可分割的整体喂给 AI 脚本处理
      "recognizer/patterns/llm_pinyin": "^[a-z][a-z.,?'!:<>/\\\\]*$"
    ```

3. 移除缓存、配置和软件包：

    ```bash
    gio trash ~/.config/rime-llm-translator ~/.cache/rime-llm-translator ~/.cache/rime-llm-translator-backup/
    yay -Rns rime-llm-translator-git
    ```

## QQ修复

<https://github.com/SHORiN-KiWATA/linuxqq-wayland-fix>

为了解决 QQ 以 Wayland 运行时剪贴板与系统不互通（右键复制、粘贴图片和文件无效）、无法屏幕共享的问题，我自制了 linuxqq-wayland-fix，已经预装。从应用菜单的「QQ（Wayland修复版）」打开 QQ 即可。如果遇到异常，可以运行 `linuxqq-wayland-fix --doctor` 自检，或者到 GitHub 仓库提交 bug。

## Thunar 右键菜单

右键菜单里的一部分操作只在用得上的时候显示，这个功能由我自制的 Thunar 插件 `thunar-smart-actions` 提供，已经预装。

| 操作 | 什么时候显示 | 快捷键 |
|---|---|---|
| `粘贴为链接` | 剪贴板里有复制的文件 | `Ctrl+Shift+V` |
| `粘贴图片` | 剪贴板里有图片 | `Ctrl+Alt+V` |
| `在此处打开 VSCode` | 安装了 VSCode | 无 |

如果想添加自己的操作，把脚本放进 `~/.config/Thunar/actions/` 并给它执行权限即可，写法可以看[插件的说明](https://github.com/SHORiN-KiWATA/thunar-smart-actions)。

## Thunar 外观

Thunar 的圆角外观写在 `~/.config/gtk-3.0/gtk.css` 里，你可以直接修改这个文件，`shorindms update` 不会覆盖它。其中 `@import url("dank-colors.css");` 这一行用来导入 DMS 的配色，需要保留；在 DMS 设置的 `外观` → `应用主题` 里点击 `应用 GTK 颜色` 以后，DMS 会用另一种方式设置配色并去掉这一行，这时不需要补回。

这套外观要配合 adw-gtk3 主题使用，换成别的主题时需要删除这一行以外的内容，否则 Thunar 里的字可能会看不清。

如果只是想恢复 Thunar 原来的外观，需要先运行下面的命令，再删除这一行以外的内容，否则下次更新时会重新放进来：

```bash
shorindms protect ~/.config/gtk-3.0/gtk.css
```

## 图标主题

文件夹和文件的图标会跟着壁纸变色：文件夹、侧边栏的小图标和文件上的角标用的是 Papirus，文件用的是 Adwaita。如果想全部用 Adwaita，打开 `~/.config/matugen/config.toml`，在 `[templates.gtk-folder]` 里换成注释掉的那一行 `input_path`，然后更换一次壁纸即可。

每次更换壁纸时，这套图标都会重新生成并自动启用。如果想使用其他图标主题，需要先把 `[templates.gtk-folder]` 这一节删除，再到 DMS 设置的 `外观` → `图标` 里选择图标主题。

`shorindms update` 会更新这个配置文件。修改之前先运行下面的命令，更新时就会保留你的修改：

```bash
shorindms protect ~/.config/matugen/config.toml
```

## 安装和卸载软件

- `pac` 命令安装软件。安装 AUR 软件时使用 AI 审核安装脚本，不建议跳过该审核环节，AUR 是无审查的，脚本可能存在风险。
- `pacr` 命令卸载软件，卸载时可选使用 AI 查找软件残留。
- `bazaar` 是美观的图形化 Flatpak 软件商城。

## 实用命令

| 命令 | 作用 |
|---|---|
| `mirror-update` | 更新镜像源 |
| `sysup` | 更新系统 |
| `clean` | 系统清理 |
| `quicksave` | 快速存档 |
| `quickload` | 快速读档 |

运行 `shorin` 命令可以看到所有可用的便利命令。

## 有趣实用的 TUI 软件

TUI 即基于终端的用户交互程序。

| 命令 | 作用 |
|---|---|
| `gdu` | 磁盘空间管理 |
| `nmtui` | 网络配置工具 |
| `btop` | 终端任务管理器 |
| `dgop` | DMS 做的终端任务管理器 |
| `yazi` | 文档管理器 |
| `fastfetch` | 系统信息显示工具 |

## 运行 Windows 软件

<https://github.com/SHORiN-KiWATA/proton-wrapper>

此功能由 `shorin-proton-wrapper-git` AUR 包提供。双击 `.exe` 文件会自动用「运行 Windows 软件」打开，会自动使用 DW-Proton 在 `~/.proton` 目录初始化运行环境。

如果用「设置 Windows 软件运行环境」打开的话可以进行各种自定义设置，如运行器、MangoHud 屏显（帧数、硬件占用之类的）、GameScope（如果遇到窗口异常、交互异常的话可以尝试用 GameScope 打开）等。

如果 DW-Proton 无法运行软件，可以试试用 GE-Proton；如果连 GE-Proton 也不行，别的大概率也不行，建议从环境变量、运行参数入手解决问题，或者尝试兼容层以外的运行方案。

## 如果不想要了或者安装有异常可以回档

如果你是用我的 shorin-arch-setup 脚本安装的，并且根分区是 Btrfs，`/usr/local/bin` 下有两个脚本可以用来回档到运行脚本之前的状态（根分区是其他文件系统时没有这两个脚本）：

- 回到安装桌面前：`shorin-de-undochange`
- 回到运行脚本前：`shorin-undochange`

如果你是直接用 AUR 包安装的，可以运行 `shorindms remove`。

## 关于系统维护

### 1. 系统更新

请一定使用 `sysup` 命令更新系统，不要直接 `pacman -Syu`。更新时要注意是否有重要新闻。`sysup` 命令会在更新前自动创建 `quicksave-sysup` 快照，如果更新后出现问题可以从任意快照启动项进入系统运行 `quickload` 命令回档。

> 存档读档仅支持 btrfs 文件系统，使用 snapper 和 btrfs-assistant。

### 2. 系统清理

`clean` 命令可以清理软件包缓存、回收站、截图、录屏、超数量上限的快照、btrfs 备份子卷等内容。`clean all` 命令可以更进一步，清理所有软件包缓存和旧快照，只保留描述以 `Before` 开头的快照和最新的 `quicksave` 快照（两种都没有时，保留最新的一个）。

home 目录下 `.cache` 内的文件也都是可以安全删除的缓存，不过一股脑删除可能会少用户登录什么的，可以使用 `gdu` 寻找大文件删除。例外的是 `~/.cache/shorin-niri-backup` 和 `~/.cache/shorin-dms-niri-backup`，这两个文件夹是配置文件的备份，不需要时才删。

### 3. 快速存档

活用 btrfs 快照存档。我的 `quicksave` 命令可以快速创建描述为 quicksave 的快照，做不了解的事情记得先快速存档（`Mod+F5`）。我设置了合理的快照数量限制，不用担心快照占用磁盘空间，放心存。
