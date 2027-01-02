# Lumo OS — 当前状态

> 上下文压缩/换会话后的交接文件。读这一个就够。

## 目标
x86_64 轻量 Linux 桌面，512MB 可跑，sway 平铺桌面，中文可显示，交付 Live ISO。

## 交付物
- `E:\DSH\lumo\lumo.iso`（66.1MB，sha256 `fa7826ca9ddb97c32e2db13fb4333409adf9c14c1a23d3a6071d3a5cf5199739`）
- GitHub Release：<https://github.com/dsxingming/lumo/releases/tag/v0.1.0>
- 服务器同路径：`/opt/lumo/buildroot/output/images/lumo.iso`

## 构建机
- 凭据（root 密码 / 公钥路径）见本地 `.secrets.md`，已 gitignore，不入公开仓库
- 已装公钥 `E:\DSH\lumo\.ssh\id_lumo`，ssh/scp 免密
- Ubuntu 22.04，2 vCPU，7.6G + 8G swap，40G 盘

## 代码位置
- 本地：`E:\DSH\lumo\lumo-os`（BR2_EXTERNAL 树）
- 服务器：`/opt/lumo/lumo-os`，Buildroot 在 `/opt/lumo/buildroot`（2026.02.3）
- 日志：`/opt/lumo/full.log`、`/opt/lumo/inc.log`；产物 `output/images/`

## 已完成
- [x] **M1** 内核 + initramfs + squashfs + overlay + shell
- [x] **M2** sway 1.11 平铺 + swaybar 状态栏 + foot 终端 + Mesa softpipe
- [x] **M2.5** fuzzel 启动器、中文显示、真实硬件驱动（i915/radeon/nouveau）
- [x] **M4 安装器**（双语 TUI，整盘 GPT 擦除，BIOS+UEFI，实测安装+双引导启动均通过）
- [x] ISO（BIOS+UEFI 混合，Ventoy/dd 可用）
- [x] **M3 中文输入法**（wlpinyin + rime-essay；`nihao` → `你好` 正常上屏）

## 安装器要点（已实测）
- 脚本：`board/lumo/rootfs-overlay/usr/bin/lumo-install`，`lumo-installer` 负责在 foot 里启动
- 双语：首屏 `English / 简体中文`；`LUMO_LANG=zh` 可预选；`--auto /dev/vdX` 无人值守
- 分区：1MiB bios_grub + 512MiB ESP + rest ext4(GPT)
- **GRUB 默认项 = 安装器，30 秒超时**；内核参数 `lumo.installer=1` → lumo-session 置
  `/run/lumo-installer` → sway `exec lumo-autostart` 自动拉起安装器
- 内核参数 `lumo.rescue=1` → 只进 shell
- 会话崩溃保护：sway 连续失败 3 次就退回 shell，避免无限闪屏
- 关键坑（已修）：
  1. 内核**不支持 `root=UUID=`**，必须用 `root=PARTUUID=<GPT GUID>`（`sgdisk -i 3`）
  2. e2fsprogs 的 `blkid` 不支持 `-s UUID -o value`，要自己 sed 解析
  3. mke2fs 1.47 默认开 `metadata_csum_seed`/`orphan_file`，GRUB 2.06 读不了
     → `-O ^metadata_csum_seed,^orphan_file`
  4. 内核缺 `CONFIG_EFI_STUB` → UEFI 报 "kernel doesn't support EFI handover"
  5. 装好的系统没人挂 `/proc /sys /dev` → 新增 `/etc/init.d/S00mounts`
  6. `dialog` 中文乱码 → 必须 `BR2_PACKAGE_NCURSES_WCHAR=y`
  7. GRUB 工具靠宿主二进制 + 依赖库打包进 `/usr/lib/lumo/grub/{bin,lib}`，调用前加 PATH

## 中文输入法状态（重要）
已封装 `marisa-trie → opencc(host+target) → librime → wlpinyin → rime 词典 + rime-essay`。
之前“上屏乱码”（`你好` → `㘈㘪`）的根因是**缺 Rime 预设词汇表 `essay.txt`**：
单字词条没有权重时 rime 按词典原始顺序（Unicode 顺序）排序，生僻字排到前面。
补 `lumo-os/package/rime-essay/` 后 `nihao` → `你好` 正常。
/sway/config 里 `exec /usr/bin/lumo-ime` 已恢复；排查记录见 `lumo-os/docs/IME.md`。
**待办**：重新构建 ISO 才有带 essay.txt 的新镜像。

## 记忆中的关键结论（踩过的坑）
1. `CUSTOM_VERSION` + `AS_KERNEL` → 头文件退回 2.6 → glibc 被拒 → 静默变 uclibc。
   必须显式 `BR2_KERNEL_HEADERS_6_18=y`。
2. **不要设 `BR2_x86_corei7`**：glibc 会用 SSE4.2，老 CPU/QEMU 默认模型直接 SIGILL。
3. initramfs 必须含 `/lib64`（glibc 的 INTERP 路径）和 `libc.so.6`；
   shell 里 glob **不能加引号**否则不展开。
4. `/run` 挂 tmpfs 之后再建子目录，否则目录被覆盖。
5. `switch_root` 不迁移 `/dev`，须显式 `mount --move /proc /sys /dev`。
6. busybox getty 无 `-a`，Live 系统用 `tty1::respawn:-/bin/sh` 或自写会话脚本。
7. sway 上游只需 systemd 的 sd-bus 给托盘，`-Dtray=disabled` 可完全去 systemd。
8. 软渲染要 `WLR_RENDERER_ALLOW_SOFTWARE=1`。
9. 重命名包必须设 `_SOURCE`（否则下载 `sway-lumo-1.11.tar.gz` 404）。
10. 根用户构建需 `FORCE_UNSAFE_CONFIGURE=1`。
11. Windows 传脚本会丢执行位 → 构建脚本里统一 `chmod 0755`。
12. PowerShell 管道给 ssh 加 `\r`；`cmd /c` 会吃掉 `|` → 一律用脚本文件 + `bash -s < file`。

## 常用命令
```powershell
# 同步外部树
scp -r -q -i E:\DSH\lumo\.ssh\id_lumo -o StrictHostKeyChecking=no -o UserKnownHostsFile=E:\DSH\lumo\.ssh\known_hosts -o BatchMode=yes E:\DSH\lumo\lumo-os root@<构建机>:/opt/lumo/

# 增量构建（脚本在服务器 /opt/lumo/）
ssh ... "bash /opt/lumo/build_inc.sh"
# 只重装 rootfs + 出镜像（改 overlay 后用）
ssh ... "bash /opt/lumo/fast_regen.sh"
# 启动 QEMU 交互测试（串口 socket + 截图）
ssh ... "bash /opt/lumo/qemu_run.sh"
ssh ... "python3 /opt/lumo/serial_cmd.py '命令' 4"
```

## 下一步
M1–M4 里程碑已全部完成。需要重新构建一次 ISO（新增 `rime-essay` 包）并更新
Release，才能让下载到的镜像带上修正后的中文输入法。
