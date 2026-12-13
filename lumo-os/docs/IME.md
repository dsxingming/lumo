# 中文输入法（wlpinyin）—— 当前状态与调试记录

## 结论先说

**已集成，但不可用**：候选框能弹出、preedit 正确、按键被正确接管，但**候选汉字和最终上屏的文字是乱码**。
因此默认不启动（`/etc/sway/config` 里的 `exec /usr/bin/lumo-ime` 已注释）。

## 已完成的部分

- 自封装并编译通过：`marisa-trie` → `opencc`(host+target) → `librime` → `wlpinyin`
- sway/wlroots 的 `zwp_input_method_v2` + `zwp_input_popup_surface_v2` 均可用，候选框能正常弹出
- rime 词典部署成功（`luna_pinyin.table.bin` 1.2MB，反编译回去验证条目正确，例如 `你 ni`）
- 键盘接管正确：`ev_keymap` / `ev_active` / `event_key` 全部正常，Ctrl 切换中英生效
- 修复了若干环境问题（见下）

## 已验证的事实

| 检查项 | 结果 |
|---|---|
| `process_key` 返回值 | `handled=1`（rime 确实接管了按键） |
| preedit | `ni'hao` 正确 |
| 候选数量 | 6 |
| 词典反编译 | 条目正确（`344 275 240 \t n i` = `你 ni`） |
| 上屏字节 | `e3 98 88 e3 98 aa`（㘈㘪），**应为** `e4 bd a0 e5 a5 bd`（你好） |

## 已排除的原因

1. **不是词典问题**：反编译 `table.bin` 内容完全正确
2. **不是简繁转换**：换成繁体 schema `luna_pinyin` 同样乱码
3. **不是 librime 版本**：1.11.2 与 1.16.1 都乱码（且乱码字节稳定复现，说明是确定性的转换错误，不是随机内存）
4. **不是字体**：`fc-match 'sans:lang=zh'` → 文泉驿正黑，foot 渲染中文正常

## 已修复的环境问题（这些是真实 bug，值得保留）

- `HOME` 未导出 → glib 把用户目录解析成 `/.config`，rime 读到空配置。已在 `lumo-session` 里显式 `export HOME=/root` 及全部 `XDG_*`
- 缺 `symbols.yaml` → schema 编译失败（`resource could not be loaded: symbols`）
- `default.yaml` 缺 `recognizer` 段 → schema 编译失败
- `lumo-ime` 需要在启动前把 `/usr/share/lumo/rime` 复制到 `~/.config/wlpinyin`

## 下一步建议

1. **用 gdb 跟一次 `im_engine_cand_get`**：断在 `engine->iter.candidate.text` 返回处，看指针内容和长度是否与 rime 内部一致；怀疑客户端把 `RimeCandidate` 的字段读错位（结构体布局/编译器 ABI）
2. 到上游提 issue（附本文件里的字节对比）——这是个很具体的复现
3. 或退回 **fcitx5** 路线（LGPL，生态成熟，但要引入 glib2/iso-codes/libuv/fmt 等 4-5 个新包，预计 +40-60MB）

## 相关代码位置

- 包定义：`package/{marisa-trie,opencc,librime,wlpinyin,rime-luna-pinyin}/`
- 补丁：`package/wlpinyin/0001-start-in-chinese-mode.patch`
- 数据：`board/lumo/rootfs-overlay/usr/share/lumo/rime/`
- 启动脚本：`board/lumo/rootfs-overlay/usr/bin/lumo-ime`
