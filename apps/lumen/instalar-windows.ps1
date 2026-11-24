# Instala o Lumen neste Windows: servidor escondido (liga sozinho) + icone na Area de Trabalho
$ErrorActionPreference = 'Continue'
$dir  = Split-Path -Parent $MyInvocation.MyCommand.Path
$nome = 'Lumen'
$velho = Join-Path ([Environment]::GetFolderPath('Desktop')) ('Proje' + [char]0x00E7 + [char]0x00E3 + 'o.lnk')
Remove-Item $velho -ErrorAction SilentlyContinue
Write-Host ''
Write-Host '  Instalando neste computador...'
$node = (Get-Command node -ErrorAction SilentlyContinue).Source
if (-not $node) {
  Write-Host '  O Node.js nao esta instalado. Vou abrir o site: instale a versao LTS e rode este instalador de novo.'
  Start-Process 'https://nodejs.org/pt'; Read-Host '  Enter para sair'; exit 1
}
# 1) para servidores antigos
Get-CimInstance Win32_Process -Filter "Name='node.exe'" | Where-Object { $_.CommandLine -like '*server.js*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
# 2) liga sozinho quando o Windows inicia (escondido, sem janela)
$q = '"'
$vbsText = 'Set s = CreateObject(' + $q + 'WScript.Shell' + $q + ')' + "`r`n" +
           's.CurrentDirectory = ' + $q + $dir + $q + "`r`n" +
           's.Run ' + $q+$q+$q + $node + $q+$q + ' ' + $q+$q + (Join-Path $dir 'server.js') + $q+$q+$q + ', 0, False' + "`r`n"
$vbs = Join-Path ([Environment]::GetFolderPath('Startup')) 'Projecao-servidor.vbs'
[IO.File]::WriteAllText($vbs, $vbsText, [Text.Encoding]::Unicode)
Start-Process wscript.exe -ArgumentList ($q + $vbs + $q)
# 3) icone na Area de Trabalho
$lnk = Join-Path ([Environment]::GetFolderPath('Desktop')) ($nome + '.lnk')
$s = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
$s.TargetPath = Join-Path $dir 'Abrir Projecao (Windows).bat'
$s.WorkingDirectory = $dir
$s.WindowStyle = 7
$s.IconLocation = "$env:SystemRoot\System32\shell32.dll,15"
$s.Save()
# 4) confere
$ok = $false
for ($i=0; $i -lt 8; $i++) { Start-Sleep -Seconds 1; try { Invoke-WebRequest -UseBasicParsing -TimeoutSec 1 'http://localhost:3000/ping' | Out-Null; $ok=$true; break } catch {} }
Write-Host ''
if ($ok) {
  Write-Host '  Pronto! O servidor esta ligado, escondido, e vai ligar sozinho sempre que o Windows iniciar.'
  Write-Host ('  O icone "' + $nome + '" foi criado na Area de Trabalho: e so dar dois cliques nele.')
} else {
  Write-Host '  O icone foi criado, mas o servidor nao respondeu ainda. Se o Windows perguntar sobre o Firewall, clique em PERMITIR.'
}
Write-Host ''
Read-Host '  Enter para fechar'
