# Lumo OS

轻量级 Linux 桌面系统 —— 基于 Linux 内核，Buildroot 构建，**512MB 内存可跑**，
平铺式 Wayland 桌面，中文可显示可输入，交付为可直接 dd / Ventoy 启动的 Live ISO。

```
镜像:  lumo.iso   （BIOS + UEFI 混合启动）
桌面:  sway 1.11 平铺 + swaybar 状态栏 + foot 终端
渲染:  Mesa 26 softpipe（纯软件光栅化，不依赖 LLVM）
内存:  空闲约 130–195MB；开输入法约 190–285MB
```

## 为什么是这套组合

| 选择 | 原因 |
|---|---|
| Buildroot 2026.02 LTS | 无包管理器开销，产物完全可控，镜像小 |
| glibc | 需要可用的 `zh_CN.UTF-8` locale（CJK 字体匹配、输入法都依赖它），代价约 5MB |
| BusyBox init | 比 systemd 省 40–70MB 常驻内存，Live 场景够用 |
| sway（自封装 `sway-lumo`） | 上游只在 swaybar 托盘用 sd-bus，`-Dtray=disabled` 后无需 systemd |
| Mesa softpipe | llvmpipe 要拖 LLVM，多 60–100MB；softpipe 纯软件渲染足够日常 |
| squashfs + tmpfs overlay | 只读镜像 + 96MB 可写上层的标准 Live 方案 |

## 目录结构

```
lumo-os/                        # BR2_EXTERNAL 树
├── configs/lumo_x86_64_defconfig
├── package/sway-lumo/          # 去掉 systemd 依赖的 sway 封装
└── board/lumo/
    ├── linux/lumo_linux.config # 自定义内核配置（关键驱动内建，无模块）
    ├── initramfs/init          # 找介质 → 挂 squashfs → 叠 overlay → switch_root
    ├── post-build.sh
    ├── post-image.sh           # 拼迷你 initramfs + grub-mkrescue 出 ISO
    ├── grub/grub.cfg
    └── rootfs-overlay/         # inittab / sway 配置 / 状态栏脚本 / 字体等
```

## 构建

```bash
git clone --depth 1 --branch 2026.02.3 https://gitlab.com/buildroot.org/buildroot.git
export BR2_EXTERNAL=/path/to/lumo-os
cd buildroot
make lumo_x86_64_defconfig
make -j$(nproc)
# 产物: output/images/lumo.iso
```

宿主机依赖（Ubuntu/Debian）：

```bash
apt install build-essential bc bison flex libssl-dev cpio rsync unzip file \
            wget curl git python3 perl patch libncurses-dev xorriso \
            dosfstools mtools gdisk parted grub-pc-bin grub-efi-amd64-bin
```

以 root 构建时需要 `export FORCE_UNSAFE_CONFIGURE=1`。

## 启动链

```
GRUB (BIOS/UEFI)  →  bzImage + initrd.img
   ↓
initramfs init: 扫描块设备找 lumo/live/filesystem.squashfs
   ↓
squashfs 只读挂为 lower + tmpfs(96M) 作 upper → overlayfs
   ↓
switch_root → BusyBox init → 会话 → sway
```

## 快捷键

| 按键 | 作用 |
|---|---|
| `Super+Enter` | 打开终端 |
| `Super+d` | 应用菜单 |
| `Super+Shift+q` | 关闭窗口 |
| `Super+方向键` | 切换焦点 |
| `Super+Shift+方向键` | 移动窗口 |
| `Super+1..5` | 切换工作区 |
| `Super+f` | 全屏 |
| `Super+Shift+e` | 退出桌面 |
