# 1. Tu dong xin quyen Administrator neu chua co
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $scriptUrl = "https://raw.githubusercontent.com/clowkhxu/everyday-scripts/refs/heads/main/steam-dns.ps1"
    Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"irm '$scriptUrl' | iex`"" -Verb RunAs
    exit
}

$Host.UI.RawUI.WindowTitle = "Cong cu doi DNS & Kiem tra ket noi Steam"

function Get-ActiveAdapter {
    $route = Get-NetRoute -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue |
        Sort-Object { $_.RouteMetric + (Get-NetIPInterface -InterfaceIndex $_.InterfaceIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue).InterfaceMetric } |
        Select-Object -First 1
    if ($route) {
        return (Get-NetAdapter -InterfaceIndex $route.InterfaceIndex -ErrorAction SilentlyContinue).Name
    }
    return $null
}

$Adapter = Get-ActiveAdapter
if (-not $Adapter) {
    Write-Host "[LOI] Khong tim thay card mang nao dang ket noi Internet!" -ForegroundColor Red
    Pause
    exit
}

function Set-CustomDNS($Servers, $Label) {
    Write-Host "`n[*] Dang doi sang $Label cho '$Adapter'..."
    if ($Servers.Count -eq 0) {
        Set-DnsClientServerAddress -InterfaceAlias $Adapter -ResetServerAddresses
    } else {
        Set-DnsClientServerAddress -InterfaceAlias $Adapter -ServerAddresses $Servers
    }
    Clear-DnsClientCache
    Write-Host "[OK] Da cap nhat $Label thanh cong!" -ForegroundColor Green
    Pause
}

function Test-SteamDomains {
    $domains = @(
        "store.steampowered.com",
        "api.steampowered.com",
        "steamcommunity.com",
        "client-update.steamstatic.com",
        "cmp1-sgp1.steamserver.net"
    )
    Write-Host "`n[*] Dang kiem tra Ping va cong 443 toi 5 domain Steam...`n"

    foreach ($d in $domains) {
        Write-Host "------------------------------------------------------------"
        Write-Host "Domain: " -NoNewline
        Write-Host $d -ForegroundColor Yellow

        # 1. Kiem tra Ping (ICMP)
        $ping = Test-Connection -ComputerName $d -Count 2 -ErrorAction SilentlyContinue
        if ($ping) {
            $avgMs = [math]::Round(($ping.ResponseTime | Measure-Object -Average).Average, 1)
            $ip = $ping[0].IPV4Address.IPAddressToString
            if (-not $ip) { $ip = $ping[0].Address }
            Write-Host "  [OK]  [PING]  Phan hoi tu $ip (Trung binh: ${avgMs}ms)" -ForegroundColor Green
        } else {
            Write-Host "  [LOI] [PING]  Timeout hoac bi chan ICMP" -ForegroundColor Red
        }

        # 2. Kiem tra ket noi cong 443 (HTTPS)
        try {
            $resp = Invoke-WebRequest -Uri "https://$d" -Method Head -TimeoutSec 5 -UseBasicParsing
            Write-Host "  [OK]  [HTTPS] Ket noi thong suot (Ma HTTP: $($resp.StatusCode))" -ForegroundColor Green
        } catch {
            if ($_.Exception.Response) {
                $code = [int]$_.Exception.Response.StatusCode
                Write-Host "  [OK]  [HTTPS] Ket noi thong suot (Ma HTTP: $code)" -ForegroundColor Green
            } else {
                Write-Host "  [LOI] [HTTPS] Bi chan hoac Timeout cong 443" -ForegroundColor Red
            }
        }
    }
    Write-Host "`n============================================================"
    Write-Host "[HOAN TAT] Da kiem tra xong toan bo domain Steam."
    Write-Host "============================================================"
    Pause
}

function Restart-SteamClient {
    Write-Host "`n[*] Dang tim duong dan cai dat Steam..."
    $steamExe = (Get-ItemProperty "HKCU:\Software\Valve\Steam" -Name SteamExe -ErrorAction SilentlyContinue).SteamExe
    if (-not $steamExe) {
        $installPath = (Get-ItemProperty "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam" -Name InstallPath -ErrorAction SilentlyContinue).InstallPath
        if ($installPath) { $steamExe = Join-Path $installPath "steam.exe" }
    }
    if (-not $steamExe -or -not (Test-Path $steamExe)) {
        $steamExe = "C:\Program Files (x86)\Steam\steam.exe"
    }
    if (-not (Test-Path $steamExe)) {
        Write-Host "[LOI] Khong tim thay file steam.exe tren may!" -ForegroundColor Red
        Pause
        return
    }

    Write-Host "[*] Dang dong toan bo tien trinh Steam..."
    Stop-Process -Name "steam", "steamwebhelper" -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2

    Write-Host "[*] Dang khoi dong lai Steam ($steamExe)..."
    Start-Process -FilePath $steamExe
    Write-Host "[OK] Da gui lenh khoi dong lai Steam!" -ForegroundColor Green
    Pause
}

while ($true) {
    Clear-Host
    $currentDns = (Get-DnsClientServerAddress -InterfaceAlias $Adapter -AddressFamily IPv4).ServerAddresses -join ", "
    if (-not $currentDns) { $currentDns = "(Dang dung DNS mac dinh tu dong - DHCP)" }

    Write-Host "============================================================"
    Write-Host "       CONG CU CHUYEN DOI DNS & KIEM TRA MANG STEAM"
    Write-Host "============================================================"
    Write-Host " Card mang dang dung : " -NoNewline; Write-Host $Adapter -ForegroundColor Yellow
    Write-Host " DNS hien tai        : $currentDns"
    Write-Host "============================================================"
    Write-Host " 1. Chuyen sang Google DNS      (8.8.8.8 / 8.8.4.4)"
    Write-Host " 2. Chuyen sang Cloudflare DNS  (1.1.1.1 / 1.0.0.1)"
    Write-Host " 3. Khoi phuc DNS mac dinh      (Tu dong / DHCP)"
    Write-Host " 4. Ping & Kiem tra ket noi 5 domain Steam"
    Write-Host " 5. Khoi dong lai Steam"
    Write-Host " 6. Nhan dien lai card mang     (Neu vua doi Wi-Fi / cam day)"
    Write-Host " 0. Thoat"
    Write-Host "============================================================"
    $choice = Read-Host "Nhap lua chon cua ban [0-6]"

    switch ($choice) {
        "1" { Set-CustomDNS @("8.8.8.8", "8.8.4.4") "Google DNS" }
        "2" { Set-CustomDNS @("1.1.1.1", "1.0.0.1") "Cloudflare DNS" }
        "3" { Set-CustomDNS @() "DNS mac dinh (DHCP)" }
        "4" { Test-SteamDomains }
        "5" { Restart-SteamClient }
        "6" {
            $newAdapter = Get-ActiveAdapter
            if ($newAdapter) { $Adapter = $newAdapter }
        }
        "0" { exit }
        default {
            Write-Host "[LOI] Lua chon khong hop le!" -ForegroundColor Red
            Start-Sleep -Seconds 1
        }
    }
}
