# Lumo OS 内存实测

测试环境：QEMU 6.2，`-m 512 -smp 2 -machine q35 -cpu qemu64`，`-vga std`，
完全软件渲染（无 GPU、无 KVM 加速）。因此 CPU 占用偏高，**内存数据可信**。

## 各项实测值

| 场景 | 已用内存 | 可用 | 备注 |
|---|---|---|---|
| 刚进 shell（图形未启动） | ~46MB | 437MB | 内核 + busybox + eudev |
| sway 桌面空闲（仅状态栏） | ~91MB | 367MB | sway + swaybar + swaybg |
| 桌面 + 两个 foot 终端 | ~92MB | 366MB | 状态栏显示 358M 可用 |

`free -m` 原始输出（桌面空闲时）：

```
              total        used        free      shared  buff/cache   available
Mem:            480          91         278          10         110         367
Swap:             0           0           0
```

> total 480MB 而不是 512MB：内核、initramfs（约 2MB）和保留区吃掉的部分。

## 相对 512MB 目标的余量

- 空闲余量 **约 370MB**
- 即便开浏览器级别的大型应用（本系统不含），仍有充足余量
- 输入法（fcitx5 全套装上后）预计 +30–60MB，仍在安全区

## 关键内存决策

| 决策 | 省下的内存 |
|---|---|
| BusyBox init 而非 systemd | 40–70MB |
| Mesa softpipe 而非 llvmpipe（不拖 LLVM） | 60–100MB |
| 无 X11/XWayland，纯 Wayland | 20–40MB |
| squashfs 只读 + 96MB tmpfs upper | 无额外常驻 |
| 内核无模块、关键驱动内建 | 省掉 modules 目录与 udev 扫描 |

## 如何自己复测

```bash
qemu-system-x86_64 -m 512 -smp 2 -machine q35 -cpu qemu64 \
  -cdrom lumo.iso -boot d -vga std
```

进桌面后状态栏右上角直接显示 `RAM 已用/总量`，或按 `Super+Enter` 开终端执行 `free -m`。
