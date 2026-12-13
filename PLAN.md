# Lumo OS — 轻量 Linux 桌面发行版 项目计划 v0.2

> 2026-11-27 · 已按第一轮评审意见更新：**平铺桌面（sway 风）/ 中文可用 / 只出 Live ISO / 构建主机自购**

---

## 0. 已锁定的决策

| # | 决策 | 落地方式 |
|---|---|---|
| 1 | 构建主机走**方案 B**（用户自购 Linux VPS） | 见 [BUY.md](BUY.md)：香港轻量 2C4G / Ubuntu 24.04 |
| 2 | 桌面 = **平铺（Sway 风）** | sway（i3 兼容快捷键）+ swaybar + swaybg + foot + fuzzel |
| 3 | **中文要能用** | zh_CN.UTF-8 + Noto Sans CJK 子集 + fcitx5 拼音 |
| 4 | **只做 Live ISO** | 不写盘、不做安装器、不做持久化分区（tmpfs 全内存） |
| 5 | 代号 **Lumo** | 沿用 |

---

## 1. 一页速览

| 项 | 内容 |
|---|---|
| 形态 | x86_64 Live ISO，U 盘（Ventoy/dd）/ 虚拟机直启，**免安装** |
| 硬指标 | 512MB RAM 可进 sway 桌面并正常操作；空闲 ≤ 200MB（不含输入法）、含输入法 ≤ 280MB；ISO ≤ 250MB；QEMU 启动 ≤ 25s |
| 图形 | **sway 1.10+**（wlroots，tiling）+ swaybar 状态栏 + 自研 `lumo-status` 状态脚本 |
| 用户态 | musl + BusyBox，**无 GTK / 无 Qt / 无 systemd / 无 D-Bus 依赖** |
| 中文 | 字体子集 + fcitx5（按需启动） |
| 构建 | Buildroot 2025.02 LTS + BR2_EXTERNAL 外部树，一条命令出 ISO |
| 非目标 | 浏览器、office、安装器、ARM、持久化（v2 再议） |

---

## 2. 技术栈（v0.2）

| 层 | 选择 | 备注 |
|---|---|---|
| 内核 | Linux 6.12 LTS + 裁剪 fragment | 目标压缩后 ≤ 8MB；virtio/AHCI/NVMe/i915/amdgpu/USB HID/DRM/ext4/squashfs/overlayfs |
| C 库 | musl | 中文 UTF-8 显示无碍；本地化排序能力弱（可接受） |
| init | BusyBox init + 自写 rcS | 无 systemd |
| 会话 | seatd + libseat | 数百 KB |
| 合成器 | **sway**（wlroots） | Buildroot 已有包 ✅ |
| 状态栏 | **swaybar** + 自研 `lumo-status`（C 或 sh） | 时钟 / CPU / 内存 / 电量 / 音量 / 输入法状态 |
| 壁纸 | swaybg ✅ 已有包 | 1024×768 单图 |
| 终端 | foot ✅ 已有包 | 原生 Wayland，10MB 级 |
| 启动器 | **fuzzel**（需自封装，~30 行 Makefile） | 依赖 fcft/pixman/wayland，半天 |
| 截图 | **grim**（需自封装） | 验收取证用，半个下午 |
| 输入法 | **fcitx5 + fcitx5-chinese-addons**（需自封装） | ⚠️ 最大不确定项，见 §7 |
| 字体 | Noto Sans CJK SC 子集（常用 3500 字 + 拉丁）≈ 3–5MB | 本机用 Python fonttools 子集化，避免 VPS 上折腾 |
| 网络 | BusyBox udhcpc（有线） | 无线 v2 |
| 音频 | 不做 | — |

### Buildroot 包可用性（已核对上游仓库）

| 包 | 状态 | 处理 |
|---|---|---|
| sway / foot / swaybg / seatd / wlroots / mesa / libinput | ✅ 有 | 直接用 |
| fuzzel | ❌ 无 | 自封装（meson 包，~30 行） |
| grim | ❌ 无 | 自封装 |
| fcitx5 / fcitx5-chinese-addons | ❌ 无 | 自封装（cmake 链 + 依赖，1–2 天，风险最高） |

---

## 3. ISO 结构与启动链（Live 专用）

```
ISO9660（El Torito BIOS + EFI 分区，可 dd 到 U 盘）
├── /boot/vmlinuz-6.12
├── /boot/initramfs.cpio.gz          ~3MB：BusyBox + 扫描逻辑
├── /boot/grub/{grub.cfg, efi.img}
└── /lumo/rootfs.squashfs            ~120–180MB（xz）
        │
        ▼
GRUB → 内核 + initramfs
   → 扫描块设备，找 squashfs（标签 LUMO 或魔数）
   → losetup 挂载 squashfs（lower）
   → tmpfs 上层（overlay upper，size=96M）
   → switch_root → init → rcS
        ├─ mdev 建 /dev
        ├─ seatd
        ├─ udev 无关；straight KMS
        ├─ sway（WLR_RENDERER=auto，无 GL 时 pixman）
        └─ swaybar + swaybg + lumo-status（fcitx5 按需拉起）
```

要点：
- **无持久化**：所有写入落 tmpfs，关机即消。ISO 本身只读，掉电不坏。
- Ventoy 兼容：Ventoy 会把 ISO 虚拟成块设备，扫描逻辑按"标签/魔数"而非固定 `/dev/sr0`。
- 无 plymouth：保留文本启动 + 自绘 ASCII 开场，省 10MB 内存。

---

## 4. 512MB 内存预算（v0.2）

| 组件 | 常驻（估） |
|---|---|
| 内核 + 驱动 + slab | 45–70 MB |
| sway + wlroots + Mesa(softpipe, 无 LLVM) | 55–80 MB |
| swaybar + lumo-status | 8–12 MB |
| foot | 10–16 MB |
| fontconfig + 字形缓存 | 8–12 MB |
| swaybg | 3–5 MB |
| **空闲合计（不含输入法）** | **≈ 130–195 MB** |
| fcitx5（启动后） | +60–90 MB |
| **中文输入时合计** | **≈ 190–285 MB** |
| 余量 | **≥ 220 MB** |

验收口径：`free -m` 的 `available` + 各进程 PSS 求和，写入 `docs/MEMORY.md`，附 `grim` 截图。
> 512MB 是"能用"，不是"宽裕"。满载（多开终端 + 大文件）会触发 tmpfs 回收，属预期。

---

## 5. 中文方案

| 环节 | 做法 |
|---|---|
| 编码/locale | 全局 `LANG=zh_CN.UTF-8`；musl 不读 locale 文件也不影响 UTF-8 显示与宽度计算 |
| 字体 | Noto Sans CJK SC 子集（GB2312 常用字 + 标点 + 拉丁），pyftsubset 在本机生成，产物进 rootfs |
| 输入法 | fcitx5 + pinyin 引擎；`Ctrl+Space` 触发；**按需启动**（未用中文时不占内存） |
| Wayland 集成 | sway 支持 `text-input-v3`；foot 原生支持；fcitx5 走 wayland 前端 |
| 兜底 | fcitx5 若打包受阻 → 抽取 Alpine（同为 musl/x86_64）的 fcitx5 .apk 预编译二进制塞入 rootfs，版本锁定，仅作应急 |

---

## 6. 里程碑（v0.2）

| # | 阶段 | 内容 | 验收 | 工期 |
|---|---|---|---|---|
| D0 | 采购与接入 | 买机器、发我凭据、装依赖、拉 Buildroot | `nproc/meminfo` 正常，构建脚本能跑 | 0.5 天 |
| M1 | 最小系统 | 内核 fragment + BusyBox + initramfs + squashfs/overlay 启动链 | QEMU 512MB 串口登录，`free -m` 可用 > 450MB | 1 天 |
| M2 | 图形底座 | seatd + Mesa(softpipe) + wlroots + sway + foot，1024×768 | QEMU 512MB 出 sway 桌面，`grim` 截图成功 | 1–1.5 天 |
| M3 | 中文化 | 字体子集、locale、fcitx5 封装与联动、输入法状态栏 | 终端里 `Ctrl+Space` 打中文，截图留证 | 1–1.5 天 |
| M4 | 桌面打磨 | sway 配置（快捷键/工作区/间隙）、swaybar、壁纸、关机菜单、开机动画 | 开机到桌面 ≤ 25s，空闲 ≤ 200MB | 1 天 |
| M5 | ISO 交付 | xorriso 混合启动 ISO、Ventoy/dd 兼容、文档、内存报告 | 512MB QEMU + 真机 U 盘双验证 | 0.5–1 天 |

合计 **5–7 个工作日**，另有 1 天缓冲。首次全量构建 40–70 分钟，增量重建 3–10 分钟。

---

## 7. 风险清单（按严重度）

| 风险 | 影响 | 对策 |
|---|---|---|
| **fcitx5 自封装**（无上游包，依赖链含 glib/pango/fmt/opencc） | 中文输入可能延期 1–2 天 | 先做 M3 的"字体+locale"（半天内可见中文显示），输入法单独分支；失败走 Alpine 二进制兜底 |
| 香港机器 SSH 稳定性 / 跨境延迟 | 构建轮询慢 | 构建全在 `tmux` 里，断线不中断；结果只传 ISO |
| 2 核 4G 上 Mesa/内核编译 | OOM 或极慢 | `BR2_JLEVEL=2`、`make -j2`；必要时加 2G swap |
| 无 GPU 时软件渲染性能 | 桌面卡顿 | 锁 1024×768 + pixman/softpipe；真机 i915 正常加速 |
| musl 下 fcitx5/glib 兼容 | 输入法崩溃 | 提前在 M3 第一天打通最小链路（只拼音） |
| ISO 的 UEFI 混合启动 | 部分机器不启动 | 用 xorriso 标准模板；M5 真机验证；BIOS/UEFI 双路径 |
| 中文子集缺字 | 生僻字显示豆腐 | 子集覆盖 GB2312 + 常用 3500 + 界面固定文案，实测补字 |

---

## 8. 目录结构

```
lumo/
├── PLAN.md  BUY.md
├── docs/{ARCH.md, MEMORY.md, BUILD.md, SHOTS/}
├── br2-external/
│   ├── external.desc / external.mk / Config.in
│   ├── configs/lumo_x86_64_defconfig
│   ├── board/lumo/
│   │   ├── linux.fragment
│   │   ├── grub.cfg
│   │   ├── iso.mk（post-image 里用 xorriso 组 ISO）
│   │   ├── post-build.sh
│   │   └── rootfs-overlay/etc/{init.d,sway,profile,...}
│   └── package/{lumo-status, fuzzel, grim, fcitx5, fcitx5-chinese-addons, lumo-fonts}
├── scripts/{build.sh, run-qemu.sh}
└── out/{lumo-x86_64.iso, shots/}
```

---

## 9. 下一步（D0）

1. 你按 [BUY.md](BUY.md) 下单（香港 2C4G，Ubuntu 24.04）。
2. 把 IP / 端口 / root 密码 发我。
3. 我 30 分钟内完成：装依赖 → 拉 Buildroot → 打 BR2_EXTERNAL 骨架 → 起 M1 构建。
4. M1 出镜像后，我发你第一张 512MB 启动截图。
