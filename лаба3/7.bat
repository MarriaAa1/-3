$htmlContent = Get-Process | 
    Where-Object { $_.Id -gt 100 } |
    Select-Object Name, PriorityClass, ProductVersion, Id |
    Sort-Object Name |
    ConvertTo-Html -Title "Список процессов (Id > 100)" -PreContent "<h1>Список выполняемых процессов</h1><p>Отсортировано по имени процесса</p>"

$htmlContent | Out-File -FilePath "D:\лаба3" 

Write-Host "HTML-файл создан: C:\processes.html"