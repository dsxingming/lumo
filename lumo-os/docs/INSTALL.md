# 安装指南 / Installation

Lumo OS 有两种用法：**直接从 U 盘/光盘运行**（Live，不改硬盘），或**安装到硬盘**（可永久使用）。

## 一、制作启动介质

拿到 `lumo.iso`（约 66MB）后二选一：

| 方式 | 做法 |
|---|---|
| Ventoy | 直接把这个 ISO 拷进 Ventoy 数据分区即可 |
| dd / Rufus | 写入 U 盘（会清空 U 盘）；BIOS + UEFI 都能启动 |

## 二、启动菜单

| 菜单项 | 说明 |
|---|---|
| **Install Lumo OS** | **默认项，30 秒无操作自动进入**；进入桌面后自动弹出安装器 |
| Try Lumo OS (Live) | 只试用，不动硬盘 |
| Try Lumo OS (Live, verbose) | 同上，内核日志全开 |
| Try Lumo OS (Live, 1024x768) | 强制 1024×768 |
| Troubleshooting (safe graphics) | 关闭 KMS，只进文字 shell，用于排错或显卡不支持的机器 |

安装器本身在任何会清盘的操作前都会弹确认框，所以默认进安装器不会误伤数据。

### 两个菜单细节

- 菜单是**文字模式**的（不是图形菜单）。原因：GRUB 的图形模式会让显卡停在 graphics 模式，
  一旦内核加载不出 KMS/帧缓冲驱动，屏幕上就只剩一张卡住的 GRUB 画面——看起来像“死机”。
  文字模式没有这个问题，任何机器都能显示。
- 因为文字模式没有中文字体，**菜单本身是英文的**；中文界面在安装器里（那里有完整字体）。

### 显卡不兼容怎么办

如果开机后黑屏/卡住：

1. 按 `Ctrl+Alt+F2` 切到文字终端（tty2 常驻一个 shell）
2. 执行 `cat /var/log/sway.log` 看具体错误
3. 或者重启后选 **Troubleshooting (safe graphics)** 这一项

如果 sway 连续启动失败 3 次，系统会自动退回 shell 并在屏幕上打印最后几行日志，
不会再无限闪屏。

## 三、Live 运行

开机进 GRUB 菜单 → 选 `Lumo OS (Live)`。约 20–30 秒进桌面。

- 默认 1024×768，空闲内存约 96MB
- `Super+Enter` 终端，`Super+d` 启动器，`Super+i` 安装器
- Live 模式的修改只存在内存里，重启即丢

## 三、安装到硬盘

### 启动安装器

两种方式：

```bash
# 桌面里按 Super+i，或
lumo-installer          # 在终端里也可以直接跑 lumo-install
```

### 安装流程

1. **选择语言** —— English / 简体中文，之后所有提示都用这个语言
2. **选择磁盘** —— 列表显示 `/dev/sdX`、`/dev/nvme0n1` 及容量型号；可移动介质会被自动跳过
3. **确认擦除** —— 这一步之后目标盘上的数据不可恢复
4. **设置主机名**
5. 自动完成：分区 → 格式化 → 复制系统 → 安装引导 → 写配置

### 分区方案（整盘 GPT）

| 分区 | 大小 | 类型 | 用途 |
|---|---|---|---|
| 1 | 1 MiB | `ef02` BIOS boot | BIOS 引导用 |
| 2 | 512 MiB | `ef00` EFI System | FAT32，UEFI 引导 |
| 3 | 剩余空间 | `8300` Linux | ext4 根文件系统 |

**整盘擦除**：不支持与其它系统共存，也不保留任何原有分区。

### 引导

同时安装 **BIOS** 和 **UEFI** 两套引导：

- UEFI 走可移动介质路径 `EFI/BOOT/BOOTX64.EFI`，**不写 NVRAM**，
  这样在任何机器上都能用，也不会在别人的电脑里留下启动项
- BIOS 走 MBR + `bios_grub` 分区

内核启动参数用 `root=PARTUUID=<GPT 分区 GUID>`——内核本身不支持 `root=UUID=`（那是 initramfs 的活）。

## 四、安装后的系统

- 硬盘上的 `/` 是普通可写 ext4，不再有 overlay
- 以 root 自动登录进入 sway 桌面（Live 同为 root，无密码）
- `free -m` 可看内存占用，状态栏右上角也有

## 五、已知限制

| 项目 | 状态 |
|---|---|
| 中文输入法 | **未启用**（wlpinyin 已集成但上屏乱码，见 IME.md） |
| 中文显示 | 正常（文泉驿正黑） |
| 无线网络 | 内核未带无线驱动，有线可用 |
| 加密 / 与其它系统共存 | 不支持（刻意保持最简） |

## 六、排错

安装器失败时会显示日志路径 `/tmp/lumo-install.log`。串口控制台（`ttyS0`，115200 8N1）
在 Live 和安装后都可用，是排错最直接的方式。

常见问题：

- **UEFI 机器直接进 BIOS/找不到启动项** —— 检查固件里是否禁用了 Legacy/CSM 之外的兼容模式；本系统 UEFI 走的是 `EFI/BOOT/BOOTX64.EFI` 兜底路径
- **装完启动卡住** —— 多半是 `PARTUUID` 与分区表不匹配，用 Live 盘挂载检查 `/boot/grub/grub.cfg`
- **中文变方块** —— 字体没装上，检查 `/usr/share/fonts/wqy-zenhei/`
