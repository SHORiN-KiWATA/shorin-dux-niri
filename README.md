# shorin-dux-niri

基于Niri+DMS的桌面预设，开箱即用。

> DMS（DankMaterialShell）2.0 起更名为 Dux Shell，本项目也从 `shorin-dms-niri` 改名为 `shorin-dux-niri`，命令仍是 `shorindms`。
> 从旧包迁移：`yay -S shorin-dux-niri-git`，提示与 `shorin-dms-niri-git` 冲突时选择移除旧包即可，配置和保护名单都不受影响。


##  Usage 使用方法

- install安装

    ```
    yay -S shorin-dux-niri-git
    ```

    ```
    shorindms init 
    ```

    启动niri：
    
    ```
    niri-session
    ```

    如果你使用显示管理器的话在登录界面切换为niri

- update更新

    ```
    shorindms update
    ```
    以防万一，你的配置文件会被备份到`.cache`。

- uninstall卸载

    ```
    shorindms remove 
    ```

    ```
    yay -Rns shorin-dux-niri-git
    ```

## QQ

预装了 [linuxqq-wayland-fix](https://github.com/SHORiN-KiWATA/linuxqq-wayland-fix)，修复 QQ 以 Wayland 运行时屏幕共享、共享电脑声音和剪贴板的问题。请从应用菜单的「QQ（Wayland修复版）」打开 QQ。

## 赞助

我用业余时间自费开发了这个项目，如果觉得不错的话可以到[赞助页](https://github.com/SHORiN-KiWATA/.github/blob/main/SPONSOR.md)赞助一手，你的支持会让它持续更新下去。
