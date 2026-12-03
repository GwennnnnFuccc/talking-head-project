# edit-talking-head 技能一键安装脚本（Windows PowerShell 5.1 / 7 通用）
# 用法：在 PowerShell 中执行  irm https://raw.githubusercontent.com/GwennnnnFuccc/talking-head-project/main/install.ps1 | iex

$ErrorActionPreference = 'Stop'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch {}

$RepoUrl = 'https://github.com/GwennnnnFuccc/talking-head-project.git'
$ZipUrl  = 'https://github.com/GwennnnnFuccc/talking-head-project/archive/refs/heads/main.zip'
$SkillName = 'edit-talking-head'

function Resolve-SkillDir {
    $candidates = @(
        (Join-Path $env:USERPROFILE 'Doubao\skills'),
        (Join-Path $env:USERPROFILE '.agents\skills')
    )
    foreach ($dir in $candidates) {
        if (Test-Path -LiteralPath $dir) { return $dir }
    }
    $target = $candidates[0]
    New-Item -ItemType Directory -Path $target -Force | Out-Null
    return $target
}

$SkillDir = Resolve-SkillDir
$Target = Join-Path $SkillDir $SkillName
Write-Host "技能安装目录：$Target" -ForegroundColor Cyan

if (Test-Path -LiteralPath $Target) {
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backup = "$Target.bak-$stamp"
    Write-Host "检测到旧版本，先备份到：$backup" -ForegroundColor Yellow
    Rename-Item -LiteralPath $Target -NewName (Split-Path $backup -Leaf)
}

$git = Get-Command git -ErrorAction SilentlyContinue
if ($git) {
    Write-Host '使用 Git 安装（以后可用 git pull 升级）...' -ForegroundColor Cyan
    git clone --depth 1 $RepoUrl $Target
    if ($LASTEXITCODE -ne 0) { throw 'git clone 失败' }
} else {
    Write-Host '未检测到 Git，改用压缩包安装...' -ForegroundColor Yellow
    $tempZip = Join-Path $env:TEMP "edit-talking-head-$([guid]::NewGuid().ToString('N')).zip"
    $tempExtract = Join-Path $env:TEMP "edit-talking-head-extract-$([guid]::NewGuid().ToString('N'))"
    Invoke-WebRequest -Uri $ZipUrl -OutFile $tempZip -UseBasicParsing
    Expand-Archive -LiteralPath $tempZip -DestinationPath $tempExtract -Force
    $inner = Get-ChildItem -LiteralPath $tempExtract -Directory | Select-Object -First 1
    Move-Item -LiteralPath $inner.FullName -Destination $Target
    Remove-Item -LiteralPath $tempZip -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath $tempExtract -Recurse -Force -ErrorAction SilentlyContinue
}

if (-not (Test-Path -LiteralPath (Join-Path $Target 'SKILL.md'))) {
    throw '安装后未找到 SKILL.md，安装可能不完整'
}

Write-Host ''
Write-Host '安装成功！' -ForegroundColor Green
Write-Host "技能位置：$Target"
Write-Host '重启或新开一个 Agent 会话后，说“给我新建一期口播项目”即可使用。' -ForegroundColor Green
