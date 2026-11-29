# Poli View - one-line installer for Windows (64-bit).
#   Windows 10/11:  irm https://github.com/milika/PoliViewPublic/raw/main/install.ps1 | iex
#   Windows 7/8.1:  once, as administrator, switch TLS 1.2 on (GitHub refuses the older protocols; the README has the line),
#                   then: powershell -nop -c "iex((New-Object Net.WebClient).DownloadString('https://github.com/milika/PoliViewPublic/raw/main/install.ps1'))"
# Downloads the newest release from github.com/milika/PoliViewPublic, checks its SHA-256 against the release's SHA256SUMS.txt,
# unpacks it into %LOCALAPPDATA%\Programs\PoliView (an update keeps PoliConfig.ini and logs\), adds a Start Menu shortcut and starts the program.
# Works with PowerShell 2.0 (Windows 7) up to 5.1; options (also as environment variables, for the piped form):
# -Version 1.108.3 (default: the newest release), -Dir / POLIVIEW_DIR, -NoStart / POLIVIEW_NO_START=1, -NoShortcut / POLIVIEW_NO_SHORTCUT=1.
param(
  [string]$Version = $(if ($env:POLIVIEW_VERSION) { $env:POLIVIEW_VERSION } else { 'latest' }),
  [string]$Dir = $(if ($env:POLIVIEW_DIR) { $env:POLIVIEW_DIR } else { Join-Path $env:LOCALAPPDATA 'Programs\PoliView' }),
  [switch]$NoStart = ($env:POLIVIEW_NO_START -eq '1'),
  [switch]$NoShortcut = ($env:POLIVIEW_NO_SHORTCUT -eq '1')
)
$ErrorActionPreference = 'Stop'
try { $ProgressPreference = 'SilentlyContinue' } catch { }

# GitHub refuses the TLS versions Windows 7/8.1 use by default: prefer TLS 1.2 (needs .NET 4.5+); for PowerShell 2.0,
# which runs on .NET 3.5, switch .NET and SCHANNEL to the system defaults - needs administrator, quietly skipped without it
try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12 } catch { }
foreach ($k in @('HKLM:\SOFTWARE\Microsoft\.NETFramework\v2.0.50727', 'HKLM:\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727')) {
  if (Test-Path $k) {
    foreach ($n in @('SchUseStrongCrypto', 'SystemDefaultTlsVersions')) {
      try { Set-ItemProperty -Path $k -Name $n -Value 1 -Type DWord -ErrorAction Stop } catch { }
    }
  }
}
$protocols = 'HKLM:\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2'
if (Test-Path $protocols) {
  foreach ($p in @(@('Enabled', 1), @('DisabledByDefault', 0))) {
    try { Set-ItemProperty -Path ($protocols + '\Client') -Name $p[0] -Value $p[1] -Type DWord -ErrorAction Stop } catch { }
  }
}

# KB3140245: WinHTTP (the update check inside the program itself) does not read the SCHANNEL keys on Windows 7/8.1 - its own key
foreach ($k in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp',
                 'HKLM:\SOFTWARE\Wow6432Node\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp')) {
  try { Set-ItemProperty -Path $k -Name 'DefaultSecureProtocols' -Value 0x0A00 -Type DWord -ErrorAction Stop } catch { }
}

$base = 'https://github.com/milika/PoliViewPublic'
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('poliview-install-' + [Guid]::NewGuid().ToString('N'))
try {
  # (Is64BitOperatingSystem is .NET 4+; PowerShell 2.0 on .NET 3.5 reads it as null, so ask the environment:
  # AMD64 in a 64-bit process, PROCESSOR_ARCHITEW6432 in a 32-bit one on a 64-bit Windows)
  if (("$env:PROCESSOR_ARCHITECTURE" -ne 'AMD64') -and ("$env:PROCESSOR_ARCHITEW6432" -ne 'AMD64')) { throw 'Poli View needs 64-bit Windows.' }
  New-Item -ItemType Directory -Path $tmp | Out-Null

  $c = New-Object Net.WebClient
  $c.Headers.Add('User-Agent', 'PoliViewInstall')
  $c.Proxy = [Net.WebRequest]::GetSystemWebProxy()
  $c.Proxy.Credentials = [Net.CredentialCache]::DefaultCredentials

  Write-Host 'Poli View: looking for the newest version...'
  if (!$Version -or $Version -eq 'latest') {
    $Version = [regex]::Match($c.DownloadString($base + '/releases.atom'), 'releases/tag/([^<" ]+)').Groups[1].Value
    if (!$Version) { throw ('Could not find the newest version - download the zip from ' + $base + '/releases') }
  }
  if ($Version -notlike 'v*') { $Version = 'v' + $Version }
  $zipName = 'PoliView-' + $Version.Substring(1) + '-win64.zip'
  $zip = Join-Path $tmp $zipName
  Write-Host ('Poli View {0}: downloading...' -f $Version.Substring(1))
  $c.DownloadFile($base + '/releases/download/' + $Version + '/' + $zipName, $zip)

  $want = ''
  foreach ($l in ($c.DownloadString($base + '/releases/download/' + $Version + '/SHA256SUMS.txt') -split "`n")) {
    if ($l -like ('*' + $zipName + '*')) { $want = ($l -split '\s+')[0].ToLower() }
  }
  $sha = [System.Security.Cryptography.SHA256]::Create()
  $hash = [System.BitConverter]::ToString($sha.ComputeHash([System.IO.File]::ReadAllBytes($zip))).Replace('-', '').ToLower()
  if ($hash -ne $want) { throw ('The download does not match its SHA-256 (' + $hash + ', expected ' + $want + '). Nothing was installed.') }

  Write-Host 'Unpacking...'
  $unpacked = Join-Path $tmp 'unpacked'
  New-Item -ItemType Directory -Path $unpacked | Out-Null
  $sh = New-Object -ComObject Shell.Application
  $sh.NameSpace($unpacked).CopyHere($sh.NameSpace($zip).Items(), 20)  # no dialog, yes to all
  $source = Join-Path $unpacked 'PoliView'
  for ($i = 0; ($i -lt 120) -and (-not (Test-Path (Join-Path $source 'PoliView.exe'))); $i++) { Start-Sleep -Milliseconds 500 }
  if (-not (Test-Path (Join-Path $source 'PoliView.exe'))) { throw 'The package holds no PoliView.exe.' }

  $exe = Join-Path $Dir 'PoliView.exe'
  Get-Process -Name PoliView -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | ForEach-Object {
    Write-Host 'Closing the running Poli View...'
    [void]$_.CloseMainWindow()
    if (-not $_.WaitForExit(8000)) { $_.Kill(); $_.WaitForExit(5000) | Out-Null }
  }

  New-Item -ItemType Directory -Force -Path $Dir | Out-Null
  Get-ChildItem -LiteralPath $Dir -Force | Where-Object { ($_.Name -ne 'PoliConfig.ini') -and ($_.Name -ne 'logs') } | Remove-Item -Recurse -Force
  Copy-Item -Path (Join-Path $source '*') -Destination $Dir -Recurse -Force

  if (-not $NoShortcut) {
    # the place and name Poli View itself uses when file types are associated (its Start menu shortcut), so that step replaces this one
    $lnk = Join-Path ([Environment]::GetFolderPath('StartMenu')) 'PoliView.lnk'
    $sh2 = New-Object -ComObject WScript.Shell
    $s = $sh2.CreateShortcut($lnk)
    $s.TargetPath = $exe
    $s.WorkingDirectory = $Dir
    $s.Save()
  }

  Write-Host ('Poli View {0} is installed in {1}' -f $Version.Substring(1), $Dir)
  Write-Host 'Remove it later: delete that folder and the "PoliView" Start Menu shortcut (nothing is in the registry).'
  if (-not $NoStart) { Start-Process -FilePath $exe -WorkingDirectory $Dir }
} finally {
  Remove-Item -Recurse -Force -LiteralPath $tmp -ErrorAction SilentlyContinue
}
