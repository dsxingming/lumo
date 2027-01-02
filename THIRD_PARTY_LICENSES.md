# 第三方组件与许可证

Lumo OS 是**两部分授权**的：

| 部分 | 许可证 |
|---|---|
| 本仓库自有代码（`lumo-os/` 外部树、`scripts/`、文档） | [MIT](LICENSE) |
| `lumo.iso` 里打包的第三方软件 | 各自上游许可证（见下表） |

MIT 只覆盖 Lumo 项目自己的代码；镜像里大量组件来自上游，其中一些是 GPL/LGPL 等**著佐权（copyleft）**许可证。
分发镜像时，这些组件的许可证义务由它们各自的许可证决定，与仓库顶层的 MIT 无关。

## 镜像内主要组件

下表列出直接进入镜像的主要组件及许可证。**完整清单**（含传递依赖）请用 Buildroot 的 `make legal-info` 生成，见下一节。

### 著佐权组件（分发时需提供对应源码）

| 组件 | 许可证 | 在镜像中的角色 |
|---|---|---|
| Linux kernel | GPL-2.0 | 内核 |
| BusyBox | GPL-2.0 | init / 用户态工具 |
| GNU GRUB | GPL-3.0+ | 引导器 |
| glibc | LGPL-2.1+ | C 库 |
| eudev | GPL-2.0+ | 设备管理 |
| e2fsprogs | GPL-2.0 / LGPL-2.1 | ext4 工具（安装器用） |
| dosfstools | GPL-2.0+ | FAT 工具（安装器用） |
| gptfdisk (sgdisk) | GPL-2.0+ | GPT 分区 |
| parted | GPL-3.0+ | 分区 |
| nano | GPL-3.0+ | 终端编辑器 |
| dialog | LGPL-2.1+ | 安装器 TUI |
| librime / opencc / marisa-trie / wlpinyin | BSD-3 / Apache-2.0 / BSD-2 或 LGPL-2.1+ / MIT | 输入法链路 |
| rime-luna-pinyin | LGPL-3.0+ 或 CC-BY-4.0 | 拼音词典 |
| rime-essay | LGPL-3.0 | Rime 预设词汇表（候选排序） |
| WenQuanYi Zen Hei | GPL-2.0（含字体嵌入例外） | 中文字体 |
| DejaVu | Bitstream Vera / Arev（宽松） | 西文字体 |

### 宽松许可证组件（保留许可证与版权声明即可）

sway / swaybar / swaybg / wlroots / foot / fuzzel / seatd / libinput / wayland / Mesa / fcft / ncurses 等，多为 MIT、BSD、Apache-2.0 或类似宽松许可证。

> 输入法相关：`wlpinyin` 的补丁 `lumo-os/package/wlpinyin/0001-start-in-chinese-mode.patch` 跟随上游 MIT；
> 其余自封装包只做 Buildroot 打包（`sway-lumo` 等），未修改上游源码时随上游许可证分发。

## 分发义务

- **GPL-2.0 组件**（内核、BusyBox、eudev、e2fsprogs 等）：分发二进制时须附带或提供对应源码。
- **GPL-3.0 / GPL-3.0+ 组件**（GRUB、nano、parted 等）：除源码外还涉及安装信息（Installation Information）义务。
- **LGPL 组件**（glibc 等）：须提供源码并允许用户替换该库。
- 宽松许可证组件：保留版权声明和许可证文本。
- 构建所使用的 Buildroot 本身是 GPL-2.0（它不进入镜像）。

## 如何获取完整对应源码

本仓库的 `lumo-os/` 外部树 + 固定版本的 Buildroot + `lumo_x86_64_defconfig` 已完整描述了镜像的构建输入：

1. 按 [lumo-os/README.md](lumo-os/README.md) 克隆 Buildroot **2026.02.3**，设置 `BR2_EXTERNAL`；
2. `make lumo_x86_64_defconfig`；
3. `make legal-info` —— Buildroot 会把所有包的**源码压缩包、许可证文本和清单**写到 `output/legal-info/`（`sources/`、`licenses/`、`legal-manifest` 等）。

这正是构建 `lumo.iso` 时所用的同一套源码。

> 如果你的机器能跑通构建，这一步同时就是完整的源码交付物；建议把 `output/legal-info/` 打包后随每个 Release 一起附上。

## 源码获取 / 联系

若你需要某个 GPL/LGPL 组件的源码包，但无法自行构建，请在本仓库开 [Issue](https://github.com/dsxingming/lumo/issues) 说明，我们会提供对应版本的源码归档。

---

*本文档是工程实践说明，不构成法律意见；如需正式合规审查请咨询专业人士。*
