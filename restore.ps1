# ============================================================
#  restore.ps1 — 恢复干净论文模板
#  用法：在论文文件夹中运行 .\restore.ps1
#  效果：将 main.tex 恢复为空白模板，清理编译产物
# ============================================================

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  论文模板恢复脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. 恢复 main.tex
if (Test-Path "$root\_template\main.tex") {
    Copy-Item "$root\_template\main.tex" "$root\main.tex" -Force
    Write-Host "[OK] main.tex 已恢复为空白模板" -ForegroundColor Green
} else {
    Write-Host "[ERROR] _template\main.tex 不存在！" -ForegroundColor Red
}

# 2. 清理编译产物
$artifacts = @(
    "main.aux", "main.fdb_latexmk", "main.fls", "main.log",
    "main.out", "main.synctex.gz", "main.toc", "main.pdf"
)
foreach ($f in $artifacts) {
    if (Test-Path "$root\$f") {
        Remove-Item "$root\$f" -Force
        Write-Host "[OK] 已删除 $f" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "恢复完成！现在可以开始新论文了。" -ForegroundColor Cyan
Write-Host "编辑 main.tex，将 TODO 占位内容替换为你的论文。" -ForegroundColor Cyan
