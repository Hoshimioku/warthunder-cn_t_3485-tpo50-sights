# 把游戏里的瞄具文件同步进本仓库（只复制，不删除）
param(
  [string]$Profile = "104675201",
  [string]$GameDir = "F:\SteamLibrary\steamapps\common\War Thunder"
)
$root = Join-Path $env:USERPROFILE "Documents\My Games\WarThunder\Saves\$Profile\production\UserSights"
$map = @(
  @{ from = Join-Path $root 'all_tanks\TPO50.blk';            to = Join-Path $PSScriptRoot 'sights\TPO50.blk' },
  @{ from = Join-Path $GameDir 'UserSights\TPO50_preview_tool.html'; to = Join-Path $PSScriptRoot 'tools\TPO50_preview_tool.html' },
  @{ from = Join-Path $GameDir 'UserSights\TPO50_preview.png';       to = Join-Path $PSScriptRoot 'preview\TPO50_preview.png' }
)
foreach ($m in $map) {
  if (Test-Path $m.from) { Copy-Item $m.from $m.to -Force; "已同步: " + (Split-Path $m.to -Leaf) }
  else { "跳过（找不到）: " + $m.from }
}
git status --short
