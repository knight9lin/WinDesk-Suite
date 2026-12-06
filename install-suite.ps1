param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE 'WinDeskSuite'),
    [string]$Owner = 'knight9lin'
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw '请先安装 Git for Windows：https://git-scm.com/download/win'
}

New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
$TargetDir = (Resolve-Path -LiteralPath $TargetDir).Path

$repos = @(
    @{ Name = 'wisland-plus';   Url = "https://github.com/$Owner/wisland-plus.git" },
    @{ Name = 'ClearDesk-Plus'; Url = "https://github.com/$Owner/ClearDesk-Plus.git" }
)

foreach ($repo in $repos) {
    $dest = Join-Path $TargetDir $repo.Name
    if (Test-Path -LiteralPath (Join-Path $dest '.git')) {
        Write-Host "更新已有仓库: $($repo.Name)..." -ForegroundColor Cyan
        git -C $dest pull --ff-only
    } else {
        Write-Host "克隆仓库: $($repo.Url) -> $dest" -ForegroundColor Cyan
        git clone $repo.Url $dest
    }
}

Write-Host ''
Write-Host '拉取完成！接下来：' -ForegroundColor Green
Write-Host "1. 灵动岛 (Wisland Plus): 进入 $(Join-Path $TargetDir 'wisland-plus') 运行 setup.bat，再双击 wisland.vbs 启动"
Write-Host "2. 桌面端 (ClearDesk Plus): 进入 $(Join-Path $TargetDir 'ClearDesk-Plus') 运行 .\build.ps1，然后运行 .\dist\ClearDesk.exe"
Write-Host "   (也可以直接从各仓库 Releases 页面下载编译好的绿色压缩包)"
