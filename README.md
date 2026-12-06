# Temu 印花创作 Skill（Temu Print Studio Skill）

> 一个为 Temu 原创印花小商品服务的、可复用的创作技能（skill）与工作台资料库。
> A reusable skill + working kit for creating original print patterns for small Temu products.

**English summary:** This repo is a work-in-progress kit for moos's Temu print-pattern workflow: 6 starter pattern briefs, per-product size/placement notes, a mockup-set and short-video workflow, a read-only PowerShell inventory script for existing candy-bag prints, and 8 user-provided print images (3 Christmas robin, 5 medical/health) in `assets/prints/`. It contains no finished product photos, no claims about sales, users, or platform approval.

---

## 诚实状态（请先读这一节）

本项目是**进行中的工作（work in progress）**，不是已完成的产品，也不是已上架的商品合集：

- **6 个图稿目前只是文字 brief（草稿），还没有生成/定稿的印花图片。** 见 `examples/pattern-briefs.md`。不要把它们当作已完成、可直接上架的图案。
- **重复检查尚未完成。** 糖果收纳袋的已有印花存放在用户本地 Windows 的 D 盘，云端无法直接读取；清点脚本（`scripts/inventory-candy-bags.ps1`）尚未在那台电脑上运行过，`糖果袋印花目录.md` / `糖果袋印花清单.csv` 尚未产出。**在清点结果出来之前，6 个 brief 都没有对照已有印花做过查重**，樱桃、雏菊这类常见主题尤其需要先查重再定稿、上架。
- **供应商模板尚未核对。** `docs/product-templates.md` 里的尺寸与版位提示是创作空间里的工作建议（workspace suggestions），**上架前必须对照供应商模板重新核对**，不能直接当作生产尺寸使用。
- **印花图已补 8 张（2026-12-06）。** 见 `assets/prints/`：3 张圣诞知更鸟、5 张医疗 / 健康主题，均为 1340 × 1880 px JPEG。它们是用户提供的已有图案图片，**尚未查重、尚未定稿**，不要直接当作可上架图案。
- **没有截图、没有演示 GIF、没有实拍图。** 本仓库目前不含样机图与演示 GIF；等样机图产出后，再补真实素材。
- **没有使用量、销量、星标、用户数方面的任何宣称。** 本项目不声称用过 Grok、没有 Grok 使用记录、不声称是开源维护项目；它是为 Grok for Builders 申请准备的**代表作资料整理**，申请时应如实说明当前状态。

如果你是从 Grok for Builders 申请页点进来的：这就是申请者目前真实的工作整理，欢迎按上面状态理解，不要把它当成已完成产品。

---

## 这个项目是什么

用户 moos 在 Temu 上卖原创印花图案，主做 6 类小物品：

| 产品 | 英文 | 建议尺寸（工作建议，非生产尺寸） |
|---|---|---|
| 糖果收纳袋 | Candy Pouch | 约 15 × 20 cm |
| 矩形桌布 | Tablecloth | 约 140 × 180 cm |
| 圣诞帽 | Santa Hat | 约 28 × 42 cm |
| 法兰绒地垫 | Flannel Mat | 约 40 × 60 cm |
| 帆布包 | Canvas Tote | 约 35 × 40 cm |
| 化妆镜 | Makeup Mirror | 约直径 10 cm |

工作流程分三步：**图案库 → 套图（样机）→ 电商视频**。这个仓库把这三步写成了一个可复用的 agent skill（见 `skill/temu-print-studio/SKILL.md`），并附上产品模板、6 个 starter brief 和一只读清点脚本。

创作空间（Temu 印花创作空间，2026-12-04 搭建）是实际使用的工作台；本仓库是它的文字版、可提交到 GitHub 的整理，不含工作台的数据库与图片。

## 优先级

圣诞节是 **2026-12-25**。圣诞主题优先，常青主题其次：

- 优先（圣诞）：圣诞姜饼人派对、雪夜小鹿、冬日松枝金铃
- 其次（常青）：田园小雏菊、法式红樱桃、森系小蘑菇

## 项目结构

```
temu-print-studio-skill/
├── README.md                          # 本文件：项目说明 + 诚实状态
├── LICENSE                            # MIT
├── .gitignore                         # 忽略本地图片与清点产出（不提交真实路径数据）
├── skill/
│   └── temu-print-studio/
│       └── SKILL.md                   # 可复用的 agent skill：印花创作全流程
├── scripts/
│   └── inventory-candy-bags.ps1       # 只读清点脚本（Windows PowerShell）
├── docs/
│   └── product-templates.md           # 6 款产品尺寸与版位提示（工作建议）
├── assets/
│   └── prints/
│       ├── README.md                  # 8 张印花图目录：3 张圣诞知更鸟 + 5 张医疗/健康
│       ├── christmas-robin-*.jpg      # 圣诞知更鸟（3 张）
│       └── medical-*.jpg              # 医疗 / 健康（5 张）
└── examples/
    └── pattern-briefs.md              # 6 个 starter 图案 brief（草稿）
```

## 怎么用

### 1. 用 skill 写一个新图案 brief

按 `skill/temu-print-studio/SKILL.md` 的 brief 格式写：名称、创意描述、画风（8 选 1）、配色（6 选 1）、标签、适用产品、版位备注。写完先存草稿，不要直接当作已定稿。

画风（8 种）：可爱卡通、水彩手绘、扁平插画、复古海报、极简线条、Y2K潮流、节日喜庆、森系植物。

配色（6 套，色值见 `skill/temu-print-studio/SKILL.md` 与 `examples/pattern-briefs.md`）：糖果粉、圣诞经典、薄荷夏日、复古大地、莓果紫、奶油黄。

### 2. 查重（必须做，未完成前不要定稿）

在放有已有印花的 Windows 电脑上，以管理员身份打开 PowerShell，运行：

```powershell
# 先确认路径与脚本位置，再运行；脚本只读原图，只写一个 CSV
.\scripts\inventory-candy-bags.ps1
```

脚本会：按日期子文件夹统计数量与总大小，并把完整清单导出为同目录下的 `糖果袋印花清单.csv`（列：日期 / 文件名 / 大小KB / 完整路径）。

拿到 CSV 后，对照 `examples/pattern-briefs.md` 做查重：同名、同尺寸、同一主题的都要标记为疑似重复；樱桃、雏菊等常见主题要重点看。查重通过后，再把 brief 标为定稿。

### 3. 套样机

按 `docs/product-templates.md` 的版位提示，把定稿图案套到对应产品上：调尺寸/旋转/背景，检查主体是否落在禁区（抽绳区、帽子毛边、镜面中心、地垫边缘等），确认无误再标为可上架。

### 4. 电商视频

先写一句 hook，再生成完整口播文案 + 分镜；文案要与产品真实卖点一致，不编造没有的功能与效果。

## 文字版演示（Demo walkthrough，无图）

因为目前没有真实图案图片，这里只用文字走一遍流程，不放假截图：

1. 打开 `examples/pattern-briefs.md`，选「圣诞姜饼人派对」：可爱卡通、圣诞经典配色，适用糖果收纳袋 / 圣诞帽。
2. 按 skill 的查重步骤，先跑 `scripts/inventory-candy-bags.ps1`，确认已有糖果袋印花里没有同主题，再定稿。
3. 在创作空间里把图案套到糖果收纳袋样机上：满版印花，主体避开抽绳束口区。
4. 从该图案生成一条电商视频：hook → 口播文案 → 分镜，检查文案与实物一致后完成。

真实图案图片、样机图、演示 GIF 产出后，再替换这段文字演示。

## 还缺什么（下一步）

- [ ] 在本地 Windows 上运行清点脚本，产出 `糖果袋印花清单.csv` / `糖果袋印花目录.md`
- [ ] 用清点结果给 6 个 brief 做查重，标记疑似重复
- [x] 生成第一批真实印花图片（先做圣诞主题）——2026-12-06 已补 8 张用户提供的印花图（3 张圣诞知更鸟 + 5 张医疗 / 健康），见 `assets/prints/`；仍需查重与定稿
- [ ] 对照供应商模板核对 6 款产品的生产尺寸与版位
- [ ] 产出真实样机图与一段演示 GIF，再补到 README
- [x] 决定 GitHub 仓库名并推送——已推送到 `zhongruiyisheng/temu-print-studio-skill`，本次更新为第二批提交

## License

MIT，见 `LICENSE`。
