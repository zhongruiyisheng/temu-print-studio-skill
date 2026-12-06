# Temu Print Studio Skill

A reusable agent skill for creating original print patterns for small Temu products, then turning them into mockup sets and short e-commerce videos. Built from the owner's real workflow (Temu print creation space, built 2026-12-04). Work in progress: pattern briefs are drafts, and the duplicate check against existing prints has NOT been done yet.

## When to use this skill

Use it when the user wants to:

- Write a new original print-pattern brief for a Temu small product
- Check a new pattern against existing prints before finalising it
- Build a mockup set (套图) for a pattern on one of the 6 products
- Write a short e-commerce video script + storyboard for a pattern/product
- Inventory existing candy-bag prints by date folder (read-only)

Do NOT use it to claim a pattern is final, listed, or selling. A pattern is a draft until: (1) the duplicate check passes, and (2) the supplier template has been rechecked.

## Products (6)

Sizes below are workspace suggestions from the creation space, NOT production sizes. Recheck against the supplier template before listing.

| Product | Size (suggestion) | Placement note |
|---|---|---|
| 糖果收纳袋 / Candy Pouch | 约 15 × 20 cm | 抽绳束口 · 满版印花最出效果；主体避开抽绳区 |
| 矩形桌布 / Tablecloth | 约 140 × 180 cm | 大面积平铺 · 注意四边留白 |
| 圣诞帽 / Santa Hat | 约 28 × 42 cm | 帽身三角区印花 · 避开白色毛边 |
| 法兰绒地垫 / Flannel Mat | 约 40 × 60 cm | 横版构图 · 深色更耐脏；主体避开边缘 |
| 帆布包 / Canvas Tote | 约 35 × 40 cm | 正面居中印花 · 提手区留空 |
| 化妆镜 / Makeup Mirror | 约直径 10 cm | 圆形构图 · 主体放中心；图案只做镜框/背面，不做镜面中心 |

## Styles (8) — pick exactly one per brief

可爱卡通、水彩手绘、扁平插画、复古海报、极简线条、Y2K潮流、节日喜庆、森系植物

## Palettes (6) — pick exactly one per brief

- 糖果粉：`#FF6B9D` `#FFB3C6` `#FFF0F3` `#FFD166` `#8ECAE6`
- 圣诞经典：`#C1121F` `#780000` `#2A9D8F` `#FDF0D5` `#FFB81C`
- 薄荷夏日：`#06D6A0` `#118AB2` `#073B4C` `#FFD166` `#FFFFFF`
- 复古大地：`#9C6644` `#7F5539` `#B08968` `#DDB892` `#EDE0D4`
- 莓果紫：`#7209B7` `#F72585` `#FF8FA3` `#FFC2D1` `#3A0CA3`
- 奶油黄：`#FFB81C` `#FF8C42` `#FFF3B0` `#E09F3E` `#9E2A2B`

## Pattern brief format

Every new pattern starts as a draft in this format. Do not mark it finalised until the duplicate check (below) passes.

```markdown
### 图案名称
- 创意描述：一段话，写清主体、元素、氛围、平铺方式（不要只写关键词）
- 画风：8 选 1
- 配色：6 选 1（写色值）
- 标签：如 圣诞 / 糖果 / 儿童（逗号分隔）
- 适用产品：6 选 1–2 个，并写清为什么适合
- 版位备注：主体避开哪里（抽绳区 / 毛边 / 镜面中心 / 地垫边缘等）
- 状态：草稿 / 已定稿（定稿需附查重结果）
```

Priority: Christmas (2026-12-25) first, evergreen second. Starter briefs live in `examples/pattern-briefs.md` — 3 Christmas, 3 evergreen.

## Workflow 1 — Pattern library

1. Write the brief in the format above; save as a draft.
2. Generate the seamless pattern from the brief (one-click generation in the creation space).
3. Keep the draft in the pattern library; do NOT finalise yet.

## Workflow 2 — Duplicate check (required before finalising)

Existing candy-bag prints live on the owner's local Windows machine, organised by date subfolder:

`D:\study_workspaces\7-SideBusiness\01-CrossBorderEcommerce\Lumen_and_Loom\001-选品图\003-糖果收纳袋\001-样机制作\AI原创印花图`

The cloud agent cannot read that drive. Run the inventory on that Windows machine, read-only:

1. Run `scripts/inventory-candy-bags.ps1` in PowerShell on that machine. It only reads the originals and writes one file, `糖果袋印花清单.csv`, in the same folder (columns: 日期 / 文件名 / 大小KB / 完整路径). It also prints a per-date count + total-size table.
2. Caveat: if a date folder has deeper subfolders, the CSV “日期” column is the file's direct parent folder name, not necessarily the outer date folder.
3. Compare the new brief against the inventory: same filename, same size, or same theme/elements = suspected duplicate. Cherry and daisy are common themes — check them extra carefully.
4. Only if no suspected duplicate is found, mark the brief 已定稿. If a duplicate is suspected, revise the brief or drop it, and record the reason.

**Status as of 2026-12-06: this check has NOT been run and NOT passed for any of the 6 starter briefs. Do not present them as checked.**

## Workflow 3 — Mockup set (套图)

1. Pick a finalised pattern and a product from the table above.
2. Preview live; adjust size / rotation / background.
3. Check the placement note for that product (drawstring area, fur trim, mirror centre, mat edge, handle area, tablecloth borders).
4. Only when the placement check passes, mark the mockup as listable (可上架).

## Workflow 4 — E-commerce video

1. Create a video project from a finalised pattern + product.
2. Start from one hook line, then generate a full spoken script + storyboard.
3. Keep the script editable; check every claim against the real product — do not invent features, effects, or sales claims.
4. Status flow: draft → script done → storyboard done → ready.

## Hard rules

- **Read-only on original artwork.** Never modify, move, or delete the original print images when inventorying them.
- **Recheck the supplier template before listing.** Sizes and placement notes in this repo are workspace suggestions, not production specs.
- **No fake claims.** Do not invent stars, users, sales, Grok usage, or finished images. If a demo asset does not exist yet, say so and use the text walkthrough in the README instead.
- **Christmas first.** Christmas is 2026-12-25; prioritise Christmas patterns, evergreen second.
