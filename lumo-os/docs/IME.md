# 中文输入法（wlpinyin）—— 状态与排查记录

## 结论

**已可用**：候选和上屏文字都正常（`nihao` → `你好`）。

之前“乱码”的根因不是编码转换、也不是 librime/wlpinyin 的 bug，而是**镜像里缺了
Rime 的预设词汇表 `essay.txt`（rime-essay）**。

`luna_pinyin.dict.yaml` 里单字词条大多没有显式权重，Rime 靠 `essay.txt`
（语言模型词汇表）给出词频。没有它时所有单字权重相同，候选按词典里的原始顺序
（Unicode 顺序）排，于是 `ni` 的第一候选就变成 㘈、㞾 这类生僻字，看上去像乱码：
`你好` → `㘈㘪`（`e3 98 88 e3 98 aa`，正确应为 `e4 bd a0 e5 a5 bd`）。

### 修复

- 新增 Buildroot 包 `lumo-os/package/rime-essay/`（pin 在
  `231c194e114d0cdd33cb8efb436d31faac55b8bc`），把上游的 `essay.txt` 装到
  `/usr/share/lumo/rime/`。
- `lumo_x86_64_defconfig` 打开 `BR2_PACKAGE_RIME_ESSAY=y`。
- `lumo-ime` 首次启动会把 `/usr/share/lumo/rime` 整体拷到 `~/.config/wlpinyin`，
  `essay.txt` 随之进入 rime 用户目录，部署时就会加载。
- `/etc/sway/config` 里 `exec /usr/bin/lumo-ime` 恢复为启用。

### 验证（GitHub Actions, Ubuntu 24.04 + librime 1.16.1）

用 rime_api 直接跑 `luna_pinyin`（`simulate_key_sequence("nihao ")`）：

| 数据 | 第一候选 | 字节 |
|---|---|---|
| 只有 `lumo-os/.../rime/*.yaml` + rime-luna-pinyin | 㘈㘪 | `e3 98 88 e3 98 aa` |
| 同上 + rime-essay 的 `essay.txt` | 你好 | `e4 bd a0 e5 a5 bd` |

同源问题在 `wlpinyin` 日志 `upd_text` 里也是同一串字节，所以整条链路
（rime → wlpinyin → sway）没有再做任何转换，补上 `essay.txt` 即修复。

## 之前已排除的方向（存档）

1. **不是词典内容**：`table.bin` 反编译条目正确（`你 ni` 在词典里）
2. **不是简繁转换**：去掉 simplifier / opencc 过滤同样复现
3. **不是 librime 版本**：1.11.2 与 1.16.1 一样
4. **不是字体**：`fc-match 'sans:lang=zh'` → 文泉驿正黑，foot 渲染中文正常
5. **不是 wlpinyin 结构体/ABI**：在 Ubuntu 上用系统 librime + 系统 gcc 直接调
   rime_api 也能复现，不经过 wlpinyin
6. **不是 `default.yaml` 的内容**：换成上游 rime-prelude 原版配置同样复现

## 之前修掉的真实环境问题（保留）

- `HOME` 未导出 → glib 把用户目录解析成 `/.config`，rime 读到空配置。已在
  `lumo-session` 里显式 `export HOME=/root` 及全部 `XDG_*`
- 缺 `symbols.yaml` → schema 编译失败（`resource could not be loaded: symbols`）
- `default.yaml` 缺 `recognizer` 段 → schema 编译失败
- `lumo-ime` 需要在启动前把 `/usr/share/lumo/rime` 复制到 `~/.config/wlpinyin`

## 相关代码位置

- 包定义：`package/{marisa-trie,opencc,librime,wlpinyin,rime-luna-pinyin,rime-essay}/`
- 补丁：`package/wlpinyin/0001-start-in-chinese-mode.patch`
- 数据：`board/lumo/rootfs-overlay/usr/share/lumo/rime/`
- 启动脚本：`board/lumo/rootfs-overlay/usr/bin/lumo-ime`
- sway 自启：`board/lumo/rootfs-overlay/etc/sway/config`
