#!/bin/bash
cd /tmp/wlpinyin
echo "=== text_renderer.c: font setup ==="
grep -nE "cairo_select_font_face|pango_font_description|family|monospace|sans" text_renderer.c | head -20
echo
echo "=== popup_renderer.c text calls ==="
grep -nE "pango_|cairo_show_text|cairo_move_to" popup_renderer.c text_renderer.c | head -20
