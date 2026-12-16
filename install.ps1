# MSTools – Installation ohne Setup-EXE
# Aufruf (Windows-Taste + R, einfügen, Enter):
#   powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/sabitzerm-isd/mstools-releases/main/install.ps1 | iex"
# Holt die aktuelle MSTools-Version von GitHub und spielt sie in die gewählten HiCAD-Installationen ein (exe\Plugins).
# Was PowerShell selbst lädt, bekommt keine Internet-Markierung – daher keine SmartScreen-Warnung.
# Bestehende MSTools-Dateien werden vorher nach %LOCALAPPDATA%\MSTools\Installer-Sicherung gesichert.

param([string]$Pfad, [switch]$Trocken, [switch]$Alle)

$ErrorActionPreference = 'Stop'
if ($env:MSTOOLS_INSTALL_TROCKEN -eq '1') { $Trocken = [switch]$true; $Alle = [switch]$true }   # nur zum Prüfen
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$Repo = 'sabitzerm-isd/mstools-releases'
try { $Host.UI.RawUI.WindowTitle = 'MSTools installieren' } catch {}

function Kopf($t) { Write-Host ''; Write-Host ('  ' + $t) -ForegroundColor Cyan; Write-Host ('  ' + ('-' * $t.Length)) -ForegroundColor DarkCyan }
function Ende($code) { Write-Host ''; Read-Host '  Enter zum Schließen' | Out-Null; exit $code }

# ── HiCAD-Installationen finden (Ordner mit exe\hicad.exe und exe\filegrup.dat) ──
function HicadSuchen {
    $gefunden = New-Object System.Collections.Generic.List[string]
    $wurzeln = New-Object System.Collections.Generic.List[string]
    foreach ($lw in [IO.DriveInfo]::GetDrives() | Where-Object { $_.DriveType -eq 'Fixed' -and $_.IsReady }) {
        $r = $lw.RootDirectory.FullName
        foreach ($u in 'HiCAD', 'Programme', 'Program Files', 'Program Files (x86)', 'ISD', '') { $wurzeln.Add((Join-Path $r $u)) }
    }
    foreach ($p in @($env:ProgramFiles, ${env:ProgramFiles(x86)})) { if ($p) { $wurzeln.Add((Join-Path $p 'ISD Software und Systeme')); $wurzeln.Add((Join-Path $p 'ISD Software und Systeme\HiCAD')) } }
    foreach ($w in ($wurzeln | Select-Object -Unique)) {
        if (-not (Test-Path -LiteralPath $w)) { continue }
        $kandidaten = @(Get-Item -LiteralPath $w -ErrorAction SilentlyContinue) + @(Get-ChildItem -LiteralPath $w -Directory -ErrorAction SilentlyContinue) | Where-Object { $_ }
        foreach ($k in $kandidaten) {
            if ($k.Name -notmatch 'hicad|helios|isd' -and $k.FullName -ne $w) { continue }
            foreach ($d in @($k) + @(Get-ChildItem -LiteralPath $k.FullName -Directory -ErrorAction SilentlyContinue) | Where-Object { $_ }) {
                $exe = Join-Path $d.FullName 'exe'
                if ((Test-Path -LiteralPath (Join-Path $exe 'hicad.exe')) -and (Test-Path -LiteralPath (Join-Path $exe 'filegrup.dat'))) {
                    if (-not $gefunden.Contains($d.FullName)) { $gefunden.Add($d.FullName) }
                }
            }
        }
    }
    return $gefunden
}

# MSTools läuft ab HiCAD 2026 (Hauptversion 31)
function Unterstuetzt($root) {
    try { return [int]((Get-Item -LiteralPath (Join-Path $root 'exe\hicad.exe')).VersionInfo.FileVersion.Split('.')[0]) -ge 31 } catch { return $true }
}

function HicadText($root) {
    try {
        $v = (Get-Item -LiteralPath (Join-Path $root 'exe\hicad.exe')).VersionInfo.FileVersion
        $h = [int]($v.Split('.')[0])
        return ('HiCAD {0} ({1})' -f ($h + 1995), $v)
    } catch { return 'HiCAD' }
}

Kopf 'MSTools installieren'

# ── Ziele ──
if ($Pfad) { $ziele = @($Pfad) }
else {
    Write-Host '  Suche HiCAD-Installationen …'
    $installationen = @(HicadSuchen)
    if ($installationen.Count -eq 0) {
        Write-Host '  Keine HiCAD-Installation gefunden.' -ForegroundColor Yellow
        $p = Read-Host '  Pfad der HiCAD-Installation eingeben (z. B. C:\HiCAD\HiCAD_3201) oder leer lassen zum Abbrechen'
        if (-not $p) { Ende 1 }
        $installationen = @($p.Trim('"', ' '))
    }
    Write-Host ''
    for ($i = 0; $i -lt $installationen.Count; $i++) {
        $hat = Test-Path -LiteralPath (Join-Path $installationen[$i] 'exe\Plugins\MSTools.dll')
        $txt = $(if (-not (Unterstuetzt $installationen[$i])) { '   – nicht unterstützt (MSTools ab HiCAD 2026)' } elseif ($hat) { '   – MSTools vorhanden' } else { '' })
        Write-Host ('   [{0}]  {1}   {2}{3}' -f ($i + 1), $installationen[$i], (HicadText $installationen[$i]), $txt) -ForegroundColor $(if (Unterstuetzt $installationen[$i]) { 'Gray' } else { 'DarkGray' })
    }
    $passend = @($installationen | Where-Object { Unterstuetzt $_ })
    if ($passend.Count -eq 0) { Write-Host ''; Write-Host '  Keine HiCAD-Installation ab Version 2026 gefunden – MSTools läuft erst ab HiCAD 2026.' -ForegroundColor Yellow; Ende 1 }
    if ($Alle -or $passend.Count -eq 1) { $ziele = $passend }
    else {
        Write-Host ''
        $wahl = Read-Host '  Enter = alle ab HiCAD 2026, oder Nummern (z. B. 1,3)'
        if ([string]::IsNullOrWhiteSpace($wahl)) { $ziele = $passend }
        else { $ziele = @($wahl.Split(',; ') | Where-Object { $_ -match '^\d+$' } | ForEach-Object { $installationen[[int]$_ - 1] } | Where-Object { $_ }) }
    }
}
if ($ziele.Count -eq 0) { Write-Host '  Nichts gewählt.'; Ende 1 }

# ── HiCAD muss zu sein (geladene DLLs) ──
while (-not $Trocken -and (Get-Process -Name 'hicad' -ErrorAction SilentlyContinue)) {
    Write-Host ''
    Write-Host '  HiCAD läuft noch. Bitte HiCAD speichern und schließen, dann Enter drücken.' -ForegroundColor Yellow
    Read-Host '  (Abbrechen: Fenster schließen)' | Out-Null
}

# ── Aktuelle Version von GitHub ──
Write-Host ''
Write-Host '  Hole die aktuelle Version von GitHub …'
try {
    $vj = Invoke-RestMethod -UseBasicParsing -Headers @{ 'User-Agent' = 'MSTools-Installer'; 'Accept' = 'application/vnd.github.raw' } -Uri "https://api.github.com/repos/$Repo/contents/version.json?ref=main"
} catch {
    $vj = Invoke-RestMethod -UseBasicParsing -Uri ("https://raw.githubusercontent.com/$Repo/main/version.json?nocache=" + [DateTime]::UtcNow.Ticks)
}
if ($vj -is [string]) { $vj = $vj | ConvertFrom-Json }
$version = $vj.version; $zipUrl = $vj.zip
if (-not $zipUrl) { $zipUrl = "https://github.com/$Repo/releases/download/v$version/MSTools_v$version.zip" }
Write-Host ('  MSTools {0}' -f $version) -ForegroundColor Green
$tmp = Join-Path $env:TEMP ('MSTools-Install-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
$zip = Join-Path $tmp "MSTools_v$version.zip"
Invoke-WebRequest -UseBasicParsing -Headers @{ 'User-Agent' = 'MSTools-Installer' } -Uri $zipUrl -OutFile $zip
$z = [IO.Compression.ZipFile]::OpenRead($zip)
$eintraege = @($z.Entries | Where-Object { $_.Name -and ($_.FullName -replace '\\', '/') -like 'exe/Plugins/*' })
if (-not ($eintraege | Where-Object { ($_.FullName -replace '\\', '/') -eq 'exe/Plugins/MSTools.dll' })) { $z.Dispose(); Write-Host '  Das Paket enthält keine MSTools.dll – abgebrochen.' -ForegroundColor Red; Ende 1 }

# ── Einspielen ──
$stempel = Get-Date -Format 'yyyyMMdd-HHmmss'
$sicherung = Join-Path $env:LOCALAPPDATA "MSTools\Installer-Sicherung\$stempel"
$fehler = 0; $ok = @()
foreach ($root in $ziele) {
    $plugins = Join-Path $root 'exe\Plugins'
    Write-Host ''
    Write-Host ('  {0}  ({1})' -f $root, (HicadText $root))
    if (-not (Test-Path -LiteralPath (Join-Path $root 'exe'))) { Write-Host '    kein HiCAD-Ordner – übersprungen' -ForegroundColor Yellow; continue }
    if ($Trocken) { Write-Host ('    Trockenlauf: {0} Dateien würden nach {1} geschrieben' -f $eintraege.Count, $plugins); $ok += $root; continue }
    try {
        # Sicherung des bisherigen Stands
        $alt = @(Get-ChildItem -LiteralPath $plugins -Filter 'MSTools*' -ErrorAction SilentlyContinue)
        if ($alt.Count -gt 0) {
            $ziel = Join-Path $sicherung (($root -replace '[:\\ ]', '_').Trim('_'))
            New-Item -ItemType Directory -Path $ziel -Force | Out-Null
            foreach ($a in $alt) { Copy-Item -LiteralPath $a.FullName -Destination $ziel -Recurse -Force }
        }
        $n = 0
        foreach ($e in $eintraege) {
            $rel = ($e.FullName -replace '\\', '/').Substring('exe/Plugins/'.Length)
            $dateiZiel = Join-Path $plugins ($rel -replace '/', '\')
            New-Item -ItemType Directory -Path (Split-Path $dateiZiel) -Force | Out-Null
            [IO.Compression.ZipFileExtensions]::ExtractToFile($e, $dateiZiel, $true)
            $n++
        }
        Get-ChildItem -LiteralPath $plugins -Filter 'MSTools*' -Recurse -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue
        Write-Host ('    {0} Dateien eingespielt.' -f $n) -ForegroundColor Green
        $ok += $root
    } catch [UnauthorizedAccessException] {
        $fehler++
        Write-Host '    Keine Schreibrechte. Bitte PowerShell als Administrator starten und den Befehl erneut ausführen.' -ForegroundColor Red
    } catch {
        $fehler++
        Write-Host ('    Fehler: ' + $_.Exception.Message) -ForegroundColor Red
    }
}
$z.Dispose()
Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue

Write-Host ''
if ($ok.Count -gt 0) {
    Write-Host ('  Fertig: MSTools {0} in {1} HiCAD-Installation(en). Beim nächsten HiCAD-Start ist MSTools da;' -f $version, $ok.Count) -ForegroundColor Green
    Write-Host '  danach aktualisiert es sich selbst.' -ForegroundColor Green
    if (Test-Path -LiteralPath $sicherung) { Write-Host ('  Vorheriger Stand gesichert: ' + $sicherung) }
}
Ende $(if ($fehler -gt 0) { 1 } else { 0 })
