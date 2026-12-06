#Requires -Version 5.1
<#
.SYNOPSIS
    糖果收纳袋印花 只读清点脚本（Read-only inventory for candy-bag prints）
.DESCRIPTION
    只读原图，不修改、不移动、不删除任何原图。
    只做两件事：
      1. 按日期子文件夹统计：每个日期文件夹的图片数量 + 总大小（MB），并打印表格；
      2. 把完整清单导出为同一文件夹下的 糖果袋印花清单.csv
         列：日期 / 文件名 / 大小KB / 完整路径

    根目录（按实际情况修改 $Root 一行即可）：
      D:\study_workspaces\7-SideBusiness\01-CrossBorderEcommerce\Lumen_and_Loom\001-选品图\003-糖果收纳袋\001-样机制作\AI原创印花图

    注意：
      - “日期”取的是文件的直接父文件夹名。如果某个日期文件夹里还有更深的子文件夹，
        这一列可能是子文件夹名，而不是外层日期文件夹名，查重时以“完整路径”为准。
      - 本脚本只统计图片文件（.jpg/.jpeg/.png/.webp/.bmp/.gif/.tif/.tiff），
        如需统计全部文件，把 -Include 去掉即可。
      - 脚本未在用户电脑上实测过（在云端 Linux 上编写，无 PowerShell / D 盘环境），
        使用标准 cmdlet，运行前请先确认根目录路径正确。
.NOTES
    状态：截至 2026-12-06，本脚本尚未在用户本地 Windows 上运行过，
    糖果袋印花清单.csv 尚未产出，查重尚未完成。
#>

# ===== 根目录：按实际情况修改这一行 =====
$Root = 'D:\study_workspaces\7-SideBusiness\01-CrossBorderEcommerce\Lumen_and_Loom\001-选品图\003-糖果收纳袋\001-样机制作\AI原创印花图'

if (-not (Test-Path -LiteralPath $Root)) {
    Write-Error "找不到根目录，请检查路径：$Root"
    exit 1
}

$CsvPath = Join-Path $Root '糖果袋印花清单.csv'

# 只读：递归列出图片文件，不做任何写入/移动/删除
$Files = Get-ChildItem -LiteralPath $Root -Recurse -File -Include *.jpg, *.jpeg, *.png, *.webp, *.bmp, *.gif, *.tif, *.tiff

if ($Files.Count -eq 0) {
    Write-Warning "该目录下没有找到图片文件，请检查路径或文件扩展名。"
    exit 0
}

# ---- 1. 按日期（直接父文件夹名）统计数量 + 总大小 ----
$Summary = $Files |
    Group-Object { $_.Directory.Name } |
    ForEach-Object {
        [PSCustomObject]@{
            日期     = $_.Name
            数量     = $_.Count
            总大小MB = [math]::Round(($_.Group | Measure-Object Length -Sum).Sum / 1MB, 2)
        }
    } |
    Sort-Object 日期

$Summary | Format-Table -AutoSize

$TotalMB = [math]::Round(($Files | Measure-Object Length -Sum).Sum / 1MB, 2)
Write-Host ""
Write-Host ("合计：{0} 张，{1} MB" -f $Files.Count, $TotalMB)

# ---- 2. 导出完整清单（唯一写入：这个 CSV 文件） ----
$Files |
    Select-Object `
        @{ Name = '日期';     Expression = { $_.Directory.Name } },
        @{ Name = '文件名';   Expression = { $_.Name } },
        @{ Name = '大小KB';   Expression = { [math]::Round($_.Length / 1KB, 1) } },
        @{ Name = '完整路径'; Expression = { $_.FullName } } |
    Sort-Object 日期, 文件名 |
    Export-Csv -LiteralPath $CsvPath -Encoding UTF8 -NoTypeInformation

Write-Host ""
Write-Host ("清单已导出：{0}" -f $CsvPath)
Write-Host "下一步：用这个 CSV 对照 examples/pattern-briefs.md 做查重，再决定哪些 brief 可以定稿。"
