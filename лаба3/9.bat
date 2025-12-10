Get-Process | 
    Where-Object { $_.Id -gt 100 } |
    Select-Object Name, PriorityClass, ProductVersion, Id |
    Sort-Object Name |
    Out-File -FilePath "D:\лаба3" 

Write-Host "отфильтрованы (Id > 100) и отсортированы "