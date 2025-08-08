$remoteCommand = "\\DESKTOP-78A7CST\shared\command.txt"
$localCommand = "C:\Scripts\command.txt"
$executed = @{}

while ($true) {
    try {
        # command.txt ni serverdan olib kelish
        Copy-Item $remoteCommand $localCommand -Force

        # har bir qatordagi buyruqni tekshirish
        $lines = Get-Content $localCommand
        foreach ($line in $lines) {
            if ($line -match "^(\d{2}):(\d{2})\s+(.+)$") {
                $time = "$($matches[1]):$($matches[2])"
                $command = $matches[3]
                $now = Get-Date -Format "HH:mm"
                $key = "$time|$command"

                if ($now -eq $time -and -not $executed.ContainsKey($key)) {
                    try {
                        Invoke-Expression $command
                        $executed[$key] = $true
                        Write-Host "[$now] ✅ Bajarildi: $command"
                    } catch {
                        Write-Host "[$now] ❌ Xatolik bajarishda: $_"
                    }
                }
            }
        }
    } catch {
        Write-Host "⚠️ Xatolik: $_"
    }

    Start-Sleep -Seconds 15
}
