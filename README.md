# Lumo OS

轻量级 x86_64 Linux 桌面发行版 —— Buildroot 构建，**512MB 内存可跑**，
sway 平铺式 Wayland 桌面，中文可显示可输入，交付为 dd / Ventoy 直接启动的 Live ISO。

![Lumo 平铺桌面](shots/tile1.png)

```
镜像   lumo.iso         BIOS + UEFI 混合启动，约 55MB
桌面   sway 1.11 平铺 + swaybar 状态栏 + foot 终端
渲染   Mesa softpipe（纯软件光栅化，不拖 LLVM）
内存   空闲 ~130–195MB；开输入法 ~190–285MB
启动   QEMU 下 ≤ 25s
```

## 亮点

- **512MB 能跑**：BusyBox init（省 40–70MB）、无 systemd、无 D-Bus、无 GTK/Qt
- **中文化**：`zh_CN.UTF-8` + Noto Sans CJK 子集（约 3–5MB）+ Rime 拼音链路
- **真机驱动内建**：i915 / radeon / nouveau + virtio / AHCI / NVMe / USB HID
- **安装器**：双语 TUI，整盘 GPT，BIOS + UEFI 双引导，实测装机通过
- **全程只读镜像**：squashfs lower + tmpfs upper overlay，断电不坏盘

## 状态

| 里程碑 | 内容 | 状态 |
|---|---|---|
| M1 | 内核 + initramfs + squashfs + overlay + shell | ✅ |
| M2 | sway 平铺 + swaybar + foot + Mesa softpipe | ✅ |
| M2.5 | fuzzel 启动器、中文显示、真实硬件驱动 | ✅ |
| M4 | 双语 TUI 安装器，BIOS + UEFI | ✅ |
| M3 | 中文输入法（wlpinyin + rime-essay 词汇表） | ✅ |

输入法现状与排查记录见 [lumo-os/docs/IME.md](lumo-os/docs/IME.md)。

## 两张实拍

| 中文安装向导 | 中文终端渲染 |
|---|---|
| ![安装向导](shots/zh2.png) | ![中文终端](shots/zh_welcome.png) |

## 仓库结构

```
lumo/
├── lumo-os/                 # BR2_EXTERNAL 外部树（核心代码）
│   ├── configs/lumo_x86_64_defconfig
│   ├── package/             # 自封装包：sway-lumo / fuzzel / librime / opencc / wlpinyin …
│   ├── board/lumo/          # 内核配置、initramfs、grub、rootfs-overlay、出 ISO 脚本
│   └── docs/                # IME.md / INSTALL.md / MEMORY.md
├── scripts/                 # 构建、QEMU 测试、截图、串口交互等辅助脚本
├── shots/                   # 实机/QEMU 截图
├── PLAN.md                  # 项目计划与决策
├── STATE.md                 # 当前状态与踩坑结论（交接用）
├── THIRD_PARTY_LICENSES.md  # 镜像内第三方组件许可证与源码获取
└── BUY.md                   # 构建主机选型
```

## 构建

```bash
git clone --depth 1 --branch 2026.02.3 https://gitlab.com/buildroot.org/buildroot.git
export BR2_EXTERNAL=/path/to/lumo-os
cd buildroot
make lumo_x86_64_defconfig
make -j$(nproc)          # 产物: output/images/lumo.iso
```

宿主机依赖（Ubuntu/Debian）：

```bash
apt install build-essential bc bison flex libssl-dev cpio rsync unzip file \
            wget curl git python3 perl patch libncurses-dev xorriso \
            dosfstools mtools gdisk parted grub-pc-bin grub-efi-amd64-bin
```

以 root 构建需 `export FORCE_UNSAFE_CONFIGURE=1`。

## 下载 / 试用

镜像挂在 [Releases](https://github.com/dsxingming/lumo/releases)（不进 Git 历史）：

```bash
gh release download v0.1.0 -R dsxingming/lumo -p 'lumo.iso'
# 或浏览器打开 Releases 页面直接下载
```

QEMU 里跑：

```bash
qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 -cdrom lumo.iso -boot d -vga std
```

或写 U 盘：`dd if=lumo.iso of=/dev/sdX bs=4M status=progress`（Ventoy 直接放进 ISO 目录也行）。

## 快捷键

| 按键 | 作用 |
|---|---|
| `Super+Enter` | 终端 |
| `Super+d` | 应用菜单 |
| `Super+Shift+q` | 关窗 |
| `Super+方向键` / `Super+Shift+方向键` | 切焦点 / 移窗口 |
| `Super+1..5` | 切工作区 |
| `Super+f` | 全屏 |
| `Super+Shift+e` | 退出桌面 |

## License

- 本仓库自有代码：[MIT](LICENSE) © 2026 Luo Mingxuan
- `lumo.iso` 内含第三方软件，许可证与源码获取方式见 [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md)
