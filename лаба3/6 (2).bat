$processes = Get-Process
$processes | Out-File -FilePath "D:\лаба3" 

Write-Host "Общее количество процессов: $($processes.Count)"