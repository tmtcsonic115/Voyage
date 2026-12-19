$src = 'D:\ComfyUI\ComfyUI\output\Voyage\assets\voice'
$dst = Join-Path $PSScriptRoot 'assets\voice'
$names = @('vo_clim_monsoon_01','vo_clim_monsoon_02','vo_clim_monsoon_03','vo_clim_monsoon_04','vo_clim_monsoon_05','vo_clim_monsoon_06','vo_clim_monsoon_07','vo_clim_monsoon_08','vo_clim_monsoon_09','vo_clim_monsoon_10','vo_clim_monsoon_11','vo_clim_monsoon_12','vo_side_01','vo_side_02','vo_side_03','vo_side_04','vo_side_05','vo_side_06','vo_side_07','vo_side_08','vo_side_09','vo_side_10','vo_side_11','vo_side_12','vo_side_13','vo_side_14','vo_side_15','vo_side_16','vo_side_17','vo_side_18','vo_side_19','vo_side_20','vo_side_21','vo_side_22','vo_side_23','vo_clim_drought_01','vo_clim_drought_02','vo_clim_drought_03','vo_clim_drought_04','vo_clim_drought_05','vo_clim_drought_06','vo_clim_drought_07','vo_clim_drought_08','vo_clim_drought_09','vo_clim_drought_10','vo_clim_today_01','vo_clim_today_02','vo_clim_today_03','vo_clim_today_04','vo_clim_today_05','vo_clim_today_06','vo_clim_today_07','vo_clim_today_08','vo_clim_today_09')
$ok = 0; $miss = @()
foreach ($n in $names) {
  $f = Get-ChildItem -Path $src -Filter ($n + '_*.mp3') -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
  if ($f) { Copy-Item $f.FullName (Join-Path $dst ($n + '.mp3')) -Force; $ok++ } else { $miss += $n }
}
Write-Host "Copied $ok / $($names.Count)"
if ($miss.Count) { Write-Host 'Not generated yet:'; $miss | ForEach-Object { Write-Host "  $_" } }
Read-Host 'Press Enter to close'
