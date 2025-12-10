$imageFiles = Get-ChildItem -Path "C:\Windows" -Include "*.bmp", "*.jpg", "*.jpeg" -Recurse -File -ErrorAction SilentlyContinue

$totalSize = ($imageFiles | Measure-Object -Property Length -Sum).Sum
$totalSizeMB = [math]::Round($totalSize / 1MB, 2)
$totalSizeGB = [math]::Round($totalSize / 1GB, 4)

Write-Host "СУММАРНЫЙ ОБЪЕМ ГРАФИЧЕСКИХ ФАЙЛОВ" 
Write-Host "Найдено файлов: $($imageFiles.Count)" 
Write-Host "Общий объем: $totalSizeMB MB" 
Write-Host "Общий объем: $totalSizeGB GB"