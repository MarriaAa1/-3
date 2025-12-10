$time1 = @(); &time2 = @()
1..5 | ForEach-Object { $timel += (Measure-Command {dir C:\ }).TotalMilliseconds; $time2 += (Measure-Command {ps }).Totalmilliseconds }
Savg = ($time1 | Measure-Object -Average). Average + ($time2 | Measure-Object -Average). Average / 2
"Средее dir: $([Math]::Round(($timel | Measure-Object -Average). Average,2)) мс"
"Среднее ps: $(Math]::Round(($time2 | Measure-Object -Average). Average, 2)) мc"
"Максимальное: $(($timel + $time2 | Measure-Object -Maximum). Maximum) мc"
"Минимальное: $(($timel + $time2 | Measure-Object -Minimum). Minimum) мc"
"Общее среднее: $( [Math]::Round ($avg, 2)) мс"
