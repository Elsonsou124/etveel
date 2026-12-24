@echo off
title Assistente de Formatacao
color 0B

REM =====================================================================
REM 1. ELEVACAO ADMINISTRATIVA (Windows 10 e Windows 11)
REM =====================================================================
net session >nul 2>&1
if not errorlevel 1 goto JA_ADMIN
powershell -NoProfile -Command "try { Start-Process -FilePath '%~f0' -Verb RunAs -ErrorAction Stop } catch { exit 1 }"
if errorlevel 1 goto ERRO_ADMIN
exit /b

:ERRO_ADMIN
cls
echo.
echo  ERRO 11 - Sem permissao de administrador.
echo  Abra o MENU.BAT de novo e clique em SIM na janela do Windows.
echo.
pause
exit /b

:JA_ADMIN
set "BATDRIVE=%~d0"
set "INSTALLER_FILE=%~f0"
set "APP_VER=v1.09"
set "ASSIST_RESUME=0"
set "ASSIST_REABRIR=0"
if /I "%~1"=="/RESUME" set "ASSIST_RESUME=1"
if /I "%~1"=="/REABRIR" set "ASSIST_REABRIR=1"

REM =====================================================================
REM 2. DETECTA WINDOWS 10 / WINDOWS 11 (pelo numero da build)
REM =====================================================================
:CHECA_WINDOWS
set "WIN_BUILD=0"
for /f "tokens=3" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v CurrentBuildNumber 2^>nul ^| find "CurrentBuildNumber"') do set "WIN_BUILD=%%A"
set "WIN_NOME=Windows 10"
if %WIN_BUILD% GEQ 22000 set "WIN_NOME=Windows 11"
if %WIN_BUILD% GTR 0 if %WIN_BUILD% LSS 10240 goto ERRO_WINDOWS
title Assistente de Formatacao - %WIN_NOME%
goto CHECA_POWERSHELL

:ERRO_WINDOWS
cls
echo.
echo  ERRO 12 - Windows nao suportado (build %WIN_BUILD%).
echo  Este programa funciona no Windows 10 e no Windows 11.
echo.
pause
exit /b

:CHECA_POWERSHELL
reg query "HKLM\SOFTWARE\Microsoft\PowerShell\3\PowerShellEngine" /v PowerShellVersion >nul 2>&1
if errorlevel 1 goto ERRO_POWERSHELL
goto ESCOLHA_MODO

:ERRO_POWERSHELL
echo.
echo  ERRO 13 - Este programa precisa do Windows PowerShell 3.0 ou superior e do .NET Framework 4.0 ou superior.
echo  Instale o Windows Management Framework 5.1 e abra novamente.
echo.
pause
exit /b

:ESCOLHA_MODO
if "%ASSIST_RESUME%"=="1" goto RETOMAR_MODO
if "%ASSIST_REABRIR%"=="1" goto RETOMAR_MODO
cls
echo  %APP_VER%  -  %WIN_NOME% (build %WIN_BUILD%)
echo.
echo  [1] Modo FULL
echo  [2] Modo Compacto (leve, abas simples)
echo  [3] Modo Tema GTA 6
echo.
choice /c 1234567890 /n /m "> "

if errorlevel 10 goto INICIAR_HELIX
if errorlevel 9 goto INICIAR_OUTRUN
if errorlevel 8 goto INICIAR_MATRIX
if errorlevel 7 goto INICIAR_MICA
if errorlevel 6 goto INICIAR_CARBON
if errorlevel 5 goto INICIAR_PS2
if errorlevel 4 goto INICIAR_CYBER
if errorlevel 3 goto INICIAR_GTA6
if errorlevel 2 goto INICIAR_COMPACT
if errorlevel 1 goto INICIAR_GUI

:RETOMAR_MODO
set "UI_MODE_SALVO=GUI"
if exist "%ProgramData%\AssistenteFormatacao\modo.txt" set /p UI_MODE_SALVO=<"%ProgramData%\AssistenteFormatacao\modo.txt"
if /I "%UI_MODE_SALVO%"=="HELIX" goto INICIAR_HELIX
if /I "%UI_MODE_SALVO%"=="OUTRUN" goto INICIAR_OUTRUN
if /I "%UI_MODE_SALVO%"=="MATRIX" goto INICIAR_MATRIX
if /I "%UI_MODE_SALVO%"=="MICA" goto INICIAR_MICA
if /I "%UI_MODE_SALVO%"=="CARBON" goto INICIAR_CARBON
if /I "%UI_MODE_SALVO%"=="PS2" goto INICIAR_PS2
if /I "%UI_MODE_SALVO%"=="CYBER" goto INICIAR_CYBER
if /I "%UI_MODE_SALVO%"=="GTA6" goto INICIAR_GTA6
if /I "%UI_MODE_SALVO%"=="COMPACT" goto INICIAR_COMPACT
goto INICIAR_GUI

:INICIAR_GUI
set "UI_MODE=GUI"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_GTA6
cls
set "UI_MODE=GTA6"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_COMPACT
cls
set "UI_MODE=COMPACT"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_CYBER
cls
set "UI_MODE=CYBER"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_PS2
cls
set "UI_MODE=PS2"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_CARBON
cls
set "UI_MODE=CARBON"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_MICA
cls
set "UI_MODE=MICA"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_MATRIX
cls
set "UI_MODE=MATRIX"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_OUTRUN
cls
set "UI_MODE=OUTRUN"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

:INICIAR_HELIX
cls
set "UI_MODE=HELIX"
powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -Command "$s=[IO.File]::ReadAllText($env:INSTALLER_FILE,[Text.Encoding]::UTF8); $a=$s.IndexOf('#'+'PSSTART'); $b=$s.IndexOf('#'+'PSEND'); try { iex $s.Substring($a, $b-$a) } catch { Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show(\"Erro: $_\") }"
exit /b

#PSSTART
# =====================================================================
# SEÇÃO 1: VARIÁVEIS GLOBAIS E AJUSTES DE SISTEMA (COMPARTILHADOS)
# =====================================================================
$VersaoAtual  = $env:APP_VER
$ModoExecucao = $env:UI_MODE
$WinBuild     = $env:WIN_BUILD
$WinNome      = $env:WIN_NOME

# ---------------------------------------------------------------------
# CONFIGURACAO - imagem do tema GTA 6 (hospedada no seu GitHub)
# Cole aqui o link da imagem. Pode ser o link normal do GitHub (.../blob/...) ou o link RAW:
#   https://raw.githubusercontent.com/SEU_USUARIO/SEU_REPOSITORIO/main/pasta/imagem.jpg
# A imagem e baixada para a pasta Imagens do usuario e aplicada como papel de parede.
# ---------------------------------------------------------------------
$GtaImagemUrl = 'https://raw.githubusercontent.com/Elsonsou124/etveel/main/APP.jpg'
$drive        = $env:BATDRIVE
$BASE         = "$drive\Windows\Tudo"
$WINRARDIR    = "C:\Program Files\WinRAR"

$energiaCode = @'
function Set-EnergiaNuncaSuspender {
    # Nunca suspender, hibernar, apagar a tela nem desligar o disco: na tomada (CA) e na bateria (CC),
    # em TODOS os planos de energia (inclusive o que for ativado depois). Windows 10 e Windows 11.
    try {
        $rx = '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}'
        $planos = @()
        try { $planos = @([regex]::Matches((powercfg /list 2>$null | Out-String), $rx) | ForEach-Object { $_.Value } | Select-Object -Unique) } catch {}
        $ativo = $null
        try { $m = [regex]::Match((powercfg /getactivescheme 2>$null | Out-String), $rx); if ($m.Success) { $ativo = $m.Value } } catch {}
        if ($ativo -and ($planos -notcontains $ativo)) { $planos += $ativo }
        $ajustes = @(
            @('7516b95f-f776-4464-8c53-06167f40cc99', '3c0bc021-c8a8-4e07-a973-6b14cbcb2b7e'),   # apagar a tela
            @('238c9fa8-0aad-41ed-83f4-97be242c8f20', '29f6c1db-86da-48c5-9fdb-f2b67b1f44da'),   # suspender
            @('238c9fa8-0aad-41ed-83f4-97be242c8f20', '9d7815a6-7ee4-497e-8888-515a05f02364'),   # hibernar
            @('238c9fa8-0aad-41ed-83f4-97be242c8f20', '94ac6d29-73ce-41a6-809f-6363ba21b47e'),   # suspensao hibrida (0 = desligada)
            @('238c9fa8-0aad-41ed-83f4-97be242c8f20', '7bc4a2f9-d8fc-4469-b07b-33eb785aaca0'),   # suspensao sem supervisao
            @('0012ee47-9041-4b5d-9b77-535fba8b1442', '6738e2c4-e8a5-4a42-b16a-e040e769756e'),   # desligar o disco
            @('4f971e89-eebd-4455-a8de-9e59040e7347', '5ca83367-6e45-459f-a27b-476b1d01c936')    # fechar a tampa: nao fazer nada
        )
        foreach ($g in $planos) {
            foreach ($a in $ajustes) {
                try { powercfg /setacvalueindex $g $a[0] $a[1] 0 2>$null | Out-Null } catch {}
                try { powercfg /setdcvalueindex $g $a[0] $a[1] 0 2>$null | Out-Null } catch {}
            }
        }
        foreach ($c in @('monitor-timeout-ac', 'monitor-timeout-dc', 'standby-timeout-ac', 'standby-timeout-dc', 'hibernate-timeout-ac', 'hibernate-timeout-dc', 'disk-timeout-ac', 'disk-timeout-dc')) {
            try { powercfg /change $c 0 2>$null | Out-Null } catch {}
        }
        try { powercfg /hibernate off 2>$null | Out-Null } catch {}
        if ($ativo) { try { powercfg /setactive $ativo 2>$null | Out-Null } catch {} }
        else { try { powercfg /setactive SCHEME_CURRENT 2>$null | Out-Null } catch {} }
    } catch {}
}
'@

$tweaksCode = @'
# 1.1 - Configuração de Energia (Não suspender durante instalações): nunca, na tomada e na bateria, em todos os planos
Set-EnergiaNuncaSuspender

# 1.2 - Ativar ícones clássicos na Área de Trabalho (Este Computador, Usuário, Painel)
$iconsPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel"
if (-not (Test-Path $iconsPath)) { New-Item -Path $iconsPath -Force | Out-Null }
Set-ItemProperty -Path $iconsPath -Name "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" -Value 0 -Type DWord -Force
Set-ItemProperty -Path $iconsPath -Name "{59031a47-3f72-44a7-89c5-5595fe6b30ee}" -Value 0 -Type DWord -Force
Set-ItemProperty -Path $iconsPath -Name "{5399E694-6CE5-4D6C-8FCE-1D8870FDCBA0}" -Value 0 -Type DWord -Force

# 1.3 - Ativar Visualizador de Fotos Clássico do Windows
$photoPath = "HKLM:\SOFTWARE\Microsoft\Windows Photo Viewer\Capabilities\FileAssociations"
if (-not (Test-Path $photoPath)) { New-Item -Path $photoPath -Force | Out-Null }
foreach ($ext in @('.jpg','.jpeg','.png','.bmp','.gif','.tif','.tiff')) {
    New-ItemProperty -Path $photoPath -Name $ext -Value 'PhotoViewer.FileAssoc.Tiff' -PropertyType String -Force | Out-Null
}
# 1.6 - Desativar Proteções do Windows Defender temporariamente (estado original salvo e restaurado ao final)
try { if (Get-Command Save-DefenderState -ErrorAction SilentlyContinue) { Save-DefenderState; Register-DefenderSafetyTask } } catch {}
try {
    Set-MpPreference -DisableRealtimeMonitoring $true -ErrorAction SilentlyContinue
    Set-MpPreference -DisableBehaviorMonitoring $true -ErrorAction SilentlyContinue
    Set-MpPreference -DisableBlockAtFirstSeen $true -ErrorAction SilentlyContinue
    Set-MpPreference -DisableIOAVProtection $true -ErrorAction SilentlyContinue
    Set-MpPreference -DisableScriptScanning $true -ErrorAction SilentlyContinue
    Set-MpPreference -SubmitSamplesConsent 2 -ErrorAction SilentlyContinue
    Set-MpPreference -MAPSReporting 0 -ErrorAction SilentlyContinue
} catch {}
'@
$tweaksCode = $energiaCode + "`r`n" + $tweaksCode

$winApiCode = @'
[System.Runtime.InteropServices.DllImport("Shell32.dll")]
public static extern int SHChangeNotify(int eventId, int flags, IntPtr item1, IntPtr item2);
public static void Atualizar() { SHChangeNotify(0x08000000, 0x1000, IntPtr.Zero, IntPtr.Zero); }

[System.Runtime.InteropServices.DllImport("user32.dll", CharSet = System.Runtime.InteropServices.CharSet.Auto)]
public static extern IntPtr SendMessage(IntPtr hWnd, int Msg, IntPtr wParam, IntPtr lParam);
'@

# ---- Funcoes de sistema (Defender: salvar/restaurar) usadas pelos ajustes e ao encerrar ----
$sysFuncCode = @'
function Get-AssistDir {
    # Pasta de trabalho do programa. Fica restrita a Administradores/SYSTEM: scripts guardados aqui rodam como admin.
    $d = Join-Path $env:ProgramData 'AssistenteFormatacao'
    try {
        if (-not (Test-Path -LiteralPath $d)) {
            New-Item -ItemType Directory -Force -Path $d | Out-Null
            & icacls.exe $d /inheritance:r /grant:r '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F' | Out-Null
        }
    } catch {}
    return $d
}

function Save-DefenderState {
    # Guarda o estado ORIGINAL do Defender (uma unica vez), para devolver exatamente como estava.
    try {
        $f = Join-Path (Get-AssistDir) 'defender_estado.json'
        if (Test-Path -LiteralPath $f) { return }
        $p = Get-MpPreference -ErrorAction Stop
        $o = [ordered]@{
            DisableRealtimeMonitoring = [bool]$p.DisableRealtimeMonitoring
            DisableBehaviorMonitoring = [bool]$p.DisableBehaviorMonitoring
            DisableBlockAtFirstSeen   = [bool]$p.DisableBlockAtFirstSeen
            DisableIOAVProtection     = [bool]$p.DisableIOAVProtection
            DisableScriptScanning     = [bool]$p.DisableScriptScanning
            SubmitSamplesConsent      = [int]$p.SubmitSamplesConsent
            MAPSReporting             = [int]$p.MAPSReporting
        }
        [IO.File]::WriteAllText($f, ($o | ConvertTo-Json), (New-Object System.Text.UTF8Encoding($false)))
    } catch {}
}

function Restore-DefenderProtection {
    # Devolve o Defender ao estado salvo. Devolve $true se conseguiu (ou se nao havia o que restaurar).
    try {
        $f = Join-Path (Get-AssistDir) 'defender_estado.json'
        if (-not (Test-Path -LiteralPath $f)) { return $true }
        $o = [IO.File]::ReadAllText($f, [Text.Encoding]::UTF8) | ConvertFrom-Json
        try { Set-MpPreference -DisableRealtimeMonitoring ([bool]$o.DisableRealtimeMonitoring) -ErrorAction Stop } catch {}
        try { Set-MpPreference -DisableBehaviorMonitoring ([bool]$o.DisableBehaviorMonitoring) -ErrorAction Stop } catch {}
        try { Set-MpPreference -DisableBlockAtFirstSeen ([bool]$o.DisableBlockAtFirstSeen) -ErrorAction Stop } catch {}
        try { Set-MpPreference -DisableIOAVProtection ([bool]$o.DisableIOAVProtection) -ErrorAction Stop } catch {}
        try { Set-MpPreference -DisableScriptScanning ([bool]$o.DisableScriptScanning) -ErrorAction Stop } catch {}
        try { Set-MpPreference -SubmitSamplesConsent ([int]$o.SubmitSamplesConsent) -ErrorAction Stop } catch {}
        try { Set-MpPreference -MAPSReporting ([int]$o.MAPSReporting) -ErrorAction Stop } catch {}
        $p = Get-MpPreference -ErrorAction Stop
        if ([bool]$p.DisableRealtimeMonitoring -eq [bool]$o.DisableRealtimeMonitoring) {
            Remove-Item -LiteralPath $f -Force -ErrorAction SilentlyContinue
            return $true
        }
        return $false
    } catch { return $false }
}

function Unregister-DefenderSafetyTask {
    try { Unregister-ScheduledTask -TaskName 'AssistenteReativarDefender' -Confirm:$false -ErrorAction SilentlyContinue } catch {}
}

function Register-DefenderSafetyTask {
    # Rede de seguranca: se o programa for fechado a forca ou o PC reiniciar, o Defender volta no proximo boot.
    try {
        $dir = Get-AssistDir
        $script = Join-Path $dir 'reativar_defender.ps1'
        $code = ''
        foreach ($n in 'Get-AssistDir', 'Restore-DefenderProtection', 'Unregister-DefenderSafetyTask') {
            $code += "function $n {`r`n" + (Get-Command $n -CommandType Function).ScriptBlock.ToString() + "`r`n}`r`n"
        }
        $code += "[void](Restore-DefenderProtection)`r`nUnregister-DefenderSafetyTask`r`n"
        [IO.File]::WriteAllText($script, $code, (New-Object System.Text.UTF8Encoding($true)))
        $act = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument ('-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $script + '"')
        $trg = New-ScheduledTaskTrigger -AtStartup
        $pri = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
        Register-ScheduledTask -TaskName 'AssistenteReativarDefender' -Action $act -Trigger $trg -Principal $pri -Force | Out-Null
    } catch {}
}
'@
Invoke-Expression $sysFuncCode

# No modo Compacto os ajustes (energia, Defender, icones) rodam em segundo plano para a janela abrir rapido
if ($ModoExecucao -eq 'COMPACT') {
    try {
        $childFile = Join-Path $env:TEMP ('tweaks_' + [guid]::NewGuid().ToString('N') + '.ps1')
        $childCode = "`$winApiCode = @'`r`n" + $winApiCode + "`r`n'@`r`n" + $sysFuncCode + "`r`n" + $tweaksCode +
            "`r`nAdd-Type -MemberDefinition `$winApiCode -Namespace 'WinAPI' -Name 'Desktop' -ErrorAction SilentlyContinue`r`n[WinAPI.Desktop]::Atualizar()`r`n" +
            "Remove-Item -LiteralPath `$MyInvocation.MyCommand.Path -Force -ErrorAction SilentlyContinue"
        [IO.File]::WriteAllText($childFile, $childCode, (New-Object System.Text.UTF8Encoding($true)))
        $pTweaks = Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$childFile`"" -WindowStyle Hidden -PassThru
        try { $pTweaks.PriorityClass = [System.Diagnostics.ProcessPriorityClass]::BelowNormal } catch {}
    } catch { Invoke-Expression $tweaksCode }
} else {
    Invoke-Expression $tweaksCode
    Add-Type -MemberDefinition $winApiCode -Namespace "WinAPI" -Name "Desktop" -ErrorAction SilentlyContinue
    [WinAPI.Desktop]::Atualizar()
}

# 1.5 - Gerador automático da chave de registro do WinRAR
if (-not (Test-Path "$WINRARDIR\rarreg.key")) {
    if (-not (Test-Path $WINRARDIR)) { New-Item -ItemType Directory -Force -Path $WINRARDIR | Out-Null }
    $txtPath = "$WINRARDIR\rarreg.txt"
    Set-Content -Path $txtPath -Value "RAR registration data`r`nchattchitto.com`r`nUnlimited Company License`r`nUID=45cf7e253572312b6995`r`n64122122506995900ddabb88b22559b8f25d88e1168dd8cea3bd59`r`nfe190143727199246a8460fce6cb5ffde62890079861be57638717`r`n7131ced835ed65cc743d9777f2ea71a8e32c7e593cf66794343565`r`nb41bcf56929486b8bcdac33d50ecf7739960e36503ffdcbcf7dbfc`r`n378eb1e8a5d96ddf9e5c7d6e7b122c103ee81bce156ee5ec1cf50d`r`n174c5a231523f967f5c53a4efdc7ecb9689f18a2ed6166f7608276`r`n7f5dd734a2736b2d5fb6eb5145b50ed0c7033251fe142027056408" -Force
    Rename-Item -Path $txtPath -NewName "rarreg.key" -Force
}


$errCatalogCode = @'
$ErroCatalogo = @{
    2  = @{ Nome = 'SEM_INTERNET';           Desc = 'Sem internet ou site bloqueado';                         Causa = 'O computador nao consegue acessar a internet, ou proxy/firewall/antivirus bloqueou o site.';                      Acao = 'Confira o cabo/Wi-Fi, desative VPN/proxy e tente de novo.' }
    3  = @{ Nome = 'WINGET_AUSENTE';         Desc = 'WinGet nao esta instalado e nao foi possivel instala-lo'; Causa = 'App Installer ausente e as 3 tentativas de instalacao automatica falharam.';                                       Acao = 'Instale o App Installer pela Microsoft Store e rode de novo. O programa tenta download direto quando existe link na tabela.' }
    4  = @{ Nome = 'WINGET_FONTES';          Desc = 'Catalogo (fontes) do WinGet com problema';                Causa = 'A lista de programas do WinGet esta corrompida ou nao atualizou.';                                                Acao = 'Abra o CMD como administrador e rode: winget source reset --force' }
    5  = @{ Nome = 'PACOTE_NAO_ENCONTRADO';  Desc = 'ID do programa nao existe no WinGet (ID pode ter mudado)'; Causa = 'O publicador trocou o ID do pacote ou removeu do catalogo.';                                              Acao = 'O ID desse programa mudou no WinGet. Atualize o ID na tabela de programas do codigo. Para achar o novo, rode: winget search NomeDoPrograma' }
    6  = @{ Nome = 'WINGET_INSTALACAO';      Desc = 'WinGet achou o programa mas a instalacao falhou';         Causa = 'Instalador do programa retornou erro, nao ha instalador para esta arquitetura, ou outra instalacao esta rodando.'; Acao = 'Veja o codigo bruto no log, feche outros instaladores, reinicie e tente de novo.' }
    7  = @{ Nome = 'TEMPO_LIMITE';           Desc = 'A instalacao passou do tempo limite e foi encerrada';     Causa = 'Internet lenta ou instalador travado.';                                                                          Acao = 'Tente de novo com internet melhor. Se repetir, instale manualmente.' }
    8  = @{ Nome = 'INSTALACAO_DIRETA';      Desc = 'Download/instalacao direta falhou';                       Causa = 'Link fora do ar, bloqueado, ou o instalador direto retornou erro.';                                               Acao = 'Atualize o link na tabela de programas do codigo ou instale pela pagina oficial.' }
    9  = @{ Nome = 'ARQUIVO_INVALIDO';       Desc = 'Arquivo baixado corrompido ou assinatura digital invalida'; Causa = 'Download incompleto, hash diferente ou o arquivo nao e do publicador esperado.';                              Acao = 'Tente de novo. Se repetir, baixe pela pagina oficial.' }
    10 = @{ Nome = 'NAO_DETECTADO';          Desc = 'Instalador terminou sem erro, mas o programa nao foi encontrado'; Causa = 'Instalou em outra pasta, ou precisa reiniciar para concluir.';                                           Acao = 'Reinicie o computador e confira se o programa abre.' }
    11 = @{ Nome = 'SEM_ADMIN';              Desc = 'Sem permissao de administrador';                          Causa = 'A janela do UAC (Controle de Conta) foi recusada.';                                                              Acao = 'Abra o MENU.BAT de novo e clique em SIM.' }
    12 = @{ Nome = 'WINDOWS_NAO_SUPORTADO';  Desc = 'Windows abaixo do Windows 10';                            Causa = 'Este programa suporta Windows 10 (build 10240+) e Windows 11.';                                                  Acao = 'Use Windows 10 ou 11.' }
    13 = @{ Nome = 'POWERSHELL_ANTIGO';      Desc = 'PowerShell 3.0+ / .NET 4.0+ ausente';                     Causa = 'Versao do PowerShell/.NET antiga demais.';                                                                       Acao = 'Instale o Windows Management Framework 5.1.' }
    14 = @{ Nome = 'SEM_FONTE_ALTERNATIVA';  Desc = 'WinGet falhou e nao ha link direto na tabela de programas'; Causa = 'O programa nao tem Url nem instalador especial cadastrado.';                                           Acao = 'Adicione o link direto do programa na tabela de programas do codigo ou instale manualmente.' }
    15 = @{ Nome = 'NETFX3_FALHOU';          Desc = '.NET Framework 3.5 nao foi ativado';                      Causa = 'Windows Update/WSUS bloqueado e nao ha midia do Windows (pasta sources\sxs).';                                    Acao = 'Monte a ISO do Windows (ou plugue o pendrive de instalacao) e rode de novo.' }
    16 = @{ Nome = 'REINICIO_PENDENTE';      Desc = 'Windows pede reinicializacao para concluir';              Causa = 'Instalador terminou com codigo 3010/1641.';                                                                      Acao = 'Reinicie o computador.' }
    18 = @{ Nome = 'DISCO_CHEIO';            Desc = 'Espaco em disco insuficiente';                            Causa = 'O disco de destino esta sem espaco.';                                                                            Acao = 'Libere espaco e tente de novo.' }
    19 = @{ Nome = 'ERRO_INESPERADO';        Desc = 'Erro inesperado (sem codigo conhecido)';                  Causa = 'Falha nao catalogada. Veja o codigo bruto no log.';                                                              Acao = 'Mande o LOG_DE_ERROS.txt para analise.' }
    20 = @{ Nome = 'OUTRA_INSTALACAO';       Desc = 'Outra instalacao em andamento (MSI 1618)';                Causa = 'O Windows ja esta instalando outra coisa.';                                                                      Acao = 'Espere terminar (ou reinicie) e tente de novo.' }
    24 = @{ Nome = 'WALLPAPER_FALHOU';       Desc = 'Nao foi possivel baixar ou aplicar a imagem do tema GTA 6'; Causa = 'Link incorreto (precisa ser o link da imagem), repositorio privado ou sem internet.';                              Acao = 'Confira a variavel GtaImagemUrl no inicio do MENU.BAT. O link deve abrir direto a imagem no navegador.' }
    23 = @{ Nome = 'RESTAURAR_DRIVERS';      Desc = 'Restauracao de drivers falhou ou nao achou backup';       Causa = 'Nao existe pasta Backup_Drivers com drivers, ou o pnputil recusou algum driver.';                                  Acao = 'Conecte o pendrive/HD com a pasta Backup_Drivers e tente de novo. Drivers incompativeis com este PC sao ignorados.' }
    22 = @{ Nome = 'BACKUP_DRIVERS';         Desc = 'Backup de drivers falhou ou nao exportou nenhum driver'; Causa = 'O DISM nao conseguiu exportar, falta espaco no destino ou falta permissao.';                                 Acao = 'Escolha outro disco ou pendrive com espaco livre e tente de novo.' }
    21 = @{ Nome = 'INSTALADOR_ERRO';        Desc = 'O instalador terminou com erro';                          Causa = 'O instalador (MSI/EXE) retornou codigo de falha.';                                                               Acao = 'Veja o codigo bruto no log e tente instalar manualmente.' }
}

# Codigos brutos (WinGet / Windows / MSI) traduzidos para os codigos acima
$ErroRawMap = @{
    '1460'        = 7    # timeout (gerado por este programa)
    '112'         = 18   # disco cheio
    '-2147024784' = 18   # 0x80070070 disco cheio
    '1618'        = 20   # MSI: outra instalacao em andamento
    '3010'        = 16   # reinicio pendente
    '1641'        = 16   # reinicio iniciado
    '-1978335224' = 8    # 0x8A150008 WinGet: download falhou
    '-1978335221' = 4    # 0x8A15000B WinGet: fontes invalidas
    '-1978335217' = 4    # 0x8A15000F WinGet: dados da fonte ausentes
    '-1978335216' = 6    # 0x8A150010 WinGet: sem instalador aplicavel
    '-1978335215' = 9    # 0x8A150011 WinGet: hash do instalador diferente
    '-1978335212' = 5    # 0x8A150014 WinGet: nenhum pacote encontrado
    '-1978335211' = 4    # 0x8A150015 WinGet: nenhuma fonte definida
    '-2147012889' = 2    # 0x80072EE7 nome nao resolvido (sem internet)
    '-2147012894' = 2    # 0x80072EE2 tempo esgotado na rede
    '-2147012867' = 2    # 0x80072EFD sem conexao com o servidor
}

function Convert-RawToErr {
    param($Raw)
    $k = "$Raw"
    if ($ErroRawMap.ContainsKey($k)) { return [int]$ErroRawMap[$k] }
    $r = 0
    if ([int]::TryParse($k, [ref]$r)) { if ($r -ge 1600 -and $r -le 1650) { return 21 } }
    return 19
}

function Write-ErroLog {
    param([string]$Texto)
    $linha = ("{0:yyyy-MM-dd HH:mm:ss}  {1}" -f (Get-Date), $Texto)
    try {
        $dir = Join-Path $env:TEMP 'AssistenteFormatacao'
        if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
        Add-Content -LiteralPath (Join-Path $dir 'LOG_DE_ERROS.txt') -Value $linha -Encoding UTF8 -ErrorAction Stop
    } catch {
        try { Add-Content -LiteralPath (Join-Path $env:TEMP 'assistente_erros.log') -Value $linha -ErrorAction SilentlyContinue } catch {}
    }
}

function Set-Falha {
    param([int]$Cod, [string]$Detalhe = '')
    $global:ErrCode = $Cod
    $global:ErrDet = $Detalhe
    $global:LASTEXITCODE = 1
}

function Format-ErroLinha {
    param([string]$Nome, $Raw)
    $n = 0
    if ($global:ErrCode) { $n = [int]$global:ErrCode } else { $n = Convert-RawToErr $Raw }
    $info = $ErroCatalogo[$n]
    if (-not $info) { $n = 19; $info = $ErroCatalogo[19] }
    $det = ''
    if ($global:ErrDet) { $det = ' - ' + $global:ErrDet }
    $linha = "$Nome | ERRO $n ($($info.Nome)): $($info.Desc)$det [codigo bruto: $Raw]"
    Write-ErroLog $linha
    $global:ErrCode = 0
    $global:ErrDet = ''
    return "##ERRO $linha"
}
'@

$progTableCode = @'
function Get-ProgramTableDefault {
    $t = @{}
    $t['Google.Chrome'] = @{ Nome = 'Google Chrome'; Busca = 'Google Chrome'; Alt = @('Google.Chrome.EXE'); Detect = @('Google\Chrome\Application\chrome.exe'); Url = 'https://dl.google.com/dl/chrome/install/googlechromestandaloneenterprise64.msi'; Tipo = 'msi'; Args = '/qn /norestart'; Assinatura = '(?i)(CN=Google LLC|O=Google LLC)'; Pagina = 'https://www.google.com/chrome/' }
    $t['RARLab.WinRAR'] = @{ Nome = 'WinRAR'; Busca = 'WinRAR'; Alt = @(); Detect = @('WinRAR\WinRAR.exe'); Especial = 'MenuPackage'; Pagina = 'https://www.win-rar.com/download.html' }
    $t['Guru3D.Afterburner'] = @{ Nome = 'MSI Afterburner'; Busca = 'MSI Afterburner'; Alt = @(); Detect = @('MSI Afterburner\MSIAfterburner.exe'); Especial = 'MenuPackage'; Pagina = 'https://www.msi.com/Landing/afterburner/graphics-cards' }
    $t['Adobe.Acrobat.Reader.64-bit'] = @{ Nome = 'Adobe Acrobat Reader'; Busca = 'Adobe Acrobat Reader'; Alt = @('Adobe.Acrobat.Reader.32-bit'); Detect = @('Adobe\Acrobat DC\Acrobat\Acrobat.exe', 'Adobe\Acrobat Reader DC\Reader\AcroRd32.exe'); Especial = 'Adobe'; Pagina = 'https://get.adobe.com/br/reader/' }
    $t['SumatraPDF.SumatraPDF'] = @{ Nome = 'SumatraPDF'; Busca = 'SumatraPDF'; Alt = @(); Detect = @('SumatraPDF\SumatraPDF.exe'); Pagina = 'https://www.sumatrapdfreader.org/download-free-pdf-viewer' }
    $t['Valve.Steam'] = @{ Nome = 'Steam'; Busca = 'Steam'; Alt = @(); Detect = @('Steam\steam.exe'); Url = 'https://cdn.akamai.steamstatic.com/client/installer/SteamSetup.exe'; Tipo = 'exe'; Args = '/S'; Assinatura = '(?i)Valve'; Pagina = 'https://store.steampowered.com/about/' }
    $t['EpicGames.EpicGamesLauncher'] = @{ Nome = 'Epic Games Launcher'; Busca = 'Epic Games Launcher'; Alt = @(); Detect = @('Epic Games\Launcher\Portal\Binaries\Win64\EpicGamesLauncher.exe', 'Epic Games\Launcher\Portal\Binaries\Win32\EpicGamesLauncher.exe'); Url = 'https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncherInstaller.msi'; Tipo = 'msi'; Args = '/qn /norestart'; Assinatura = '(?i)Epic Games'; Pagina = 'https://store.epicgames.com/download' }
    $t['GOG.Galaxy'] = @{ Nome = 'GOG Galaxy'; Busca = 'GOG Galaxy'; Alt = @(); Detect = @('GOG Galaxy\GalaxyClient.exe'); Url = 'https://webinstallers.gog-statics.com/download/GOG_Galaxy_2.0.exe'; Tipo = 'exe'; Args = '/VERYSILENT /NORESTART'; Assinatura = '(?i)GOG'; Pagina = 'https://www.gog.com/galaxy' }
    $t['ElectronicArts.EAApp'] = @{ Nome = 'EA App'; Busca = 'EA app'; Alt = @(); Detect = @('Electronic Arts\EA Desktop\EA Desktop\EADesktop.exe'); Url = 'https://origin-a.akamaihd.net/EA-Desktop-Client-Download/installer-releases/EAappInstaller.exe'; Tipo = 'exe'; Args = '/silent'; Assinatura = '(?i)Electronic Arts'; Pagina = 'https://www.ea.com/ea-app' }
    $t['Ubisoft.Connect'] = @{ Nome = 'Ubisoft Connect'; Busca = 'Ubisoft Connect'; Alt = @(); Detect = @('Ubisoft\Ubisoft Game Launcher\UbisoftConnect.exe'); Url = 'https://static3.cdn.ubi.com/orbit/launcher_installer/UbisoftConnectInstaller.exe'; Tipo = 'exe'; Args = '/S'; Assinatura = '(?i)Ubisoft'; Pagina = 'https://www.ubisoft.com/pt-br/ubisoft-connect/download' }
    $t['Blizzard.BattleNet'] = @{ Nome = 'Battle.net'; Busca = 'Battle.net'; Alt = @(); Detect = @('Battle.net\Battle.net.exe'); Pagina = 'https://download.battle.net/en-us/desktop' }
    $t['Discord.Discord'] = @{ Nome = 'Discord'; Busca = 'Discord'; Alt = @(); Detect = @('Discord\Update.exe'); Pagina = 'https://discord.com/download' }
    return $t
}
'@

Invoke-Expression $errCatalogCode
Invoke-Expression $progTableCode

function Write-TabelaDeErros {
    # Tabela unica de erros (texto). Gerada SOMENTE quando alguem clica num erro do log, na pasta TEMP.
    param([int]$Destaque = 0)
    $dir = Join-Path $env:TEMP 'AssistenteFormatacao'
    if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    $sb = New-Object System.Text.StringBuilder
    $linha = ('=' * 78)
    [void]$sb.AppendLine($linha)
    [void]$sb.AppendLine("  TABELA DE ERROS - Assistente de Formatacao $VersaoAtual")
    [void]$sb.AppendLine($linha)
    [void]$sb.AppendLine("  Historico das falhas: " + (Join-Path $dir 'LOG_DE_ERROS.txt'))
    [void]$sb.AppendLine("")
    if ($Destaque -gt 0 -and $ErroCatalogo.ContainsKey($Destaque)) {
        $d = $ErroCatalogo[$Destaque]
        [void]$sb.AppendLine(">>> O ERRO QUE VOCE CLICOU: ERRO $Destaque - $($d.Nome)")
        [void]$sb.AppendLine("    O que e        : $($d.Desc)")
        [void]$sb.AppendLine("    Causa provavel : $($d.Causa)")
        [void]$sb.AppendLine("    O que fazer    : $($d.Acao)")
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine($linha)
        [void]$sb.AppendLine("  TODOS OS ERROS")
        [void]$sb.AppendLine($linha)
        [void]$sb.AppendLine("")
    }
    foreach ($k in ($ErroCatalogo.Keys | Sort-Object)) {
        $i = $ErroCatalogo[$k]
        [void]$sb.AppendLine("ERRO $k - $($i.Nome)")
        [void]$sb.AppendLine("  O que e        : $($i.Desc)")
        [void]$sb.AppendLine("  Causa provavel : $($i.Causa)")
        [void]$sb.AppendLine("  O que fazer    : $($i.Acao)")
        [void]$sb.AppendLine("")
    }
    [void]$sb.AppendLine($linha)
    [void]$sb.AppendLine("  CODIGOS BRUTOS RECONHECIDOS (aparecem entre colchetes no log)")
    [void]$sb.AppendLine($linha)
    foreach ($k in ($ErroRawMap.Keys | Sort-Object { [int64]$_ })) { [void]$sb.AppendLine("  $k  ->  ERRO $($ErroRawMap[$k])") }
    [void]$sb.AppendLine("  1600 a 1650  ->  ERRO 21 (erros do Windows Installer / MSI)")
    [void]$sb.AppendLine("  qualquer outro  ->  ERRO 19")
    [void]$sb.AppendLine("  -1978335189  ->  nao e erro: o programa ja estava instalado")
    $arq = Join-Path $dir 'TABELA_DE_ERROS.txt'
    [IO.File]::WriteAllText($arq, $sb.ToString(), (New-Object System.Text.UTF8Encoding($true)))
    return $arq
}

# =====================================================================
# SEÇÃO 2: MOTOR DE INSTALAÇÃO COMPARTILHADO (COM TIMEOUT E FALLBACKS)
# =====================================================================
$appInstallHelpers = @'
$ProgressPreference = 'SilentlyContinue'
function Set-SafeTls {
    # Compativel com .NET 4.0 ate 4.8: tenta TLS 1.2 (3072) e cai para TLS 1.1 (768) se o .NET nao suportar
    try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072 }
    catch { try { [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 768 } catch {} }
}
Set-SafeTls

function Test-Os64 {
    return [bool]($env:PROCESSOR_ARCHITEW6432 -or ($env:PROCESSOR_ARCHITECTURE -eq 'AMD64') -or ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64'))
}

if (-not (Get-Command Get-CimInstance -ErrorAction SilentlyContinue)) {
    function Get-CimInstance {
        [CmdletBinding()]
        param([Parameter(Position = 0)][string]$ClassName)
        Get-WmiObject -Class $ClassName
    }
}

if (-not (Get-Command Expand-Archive -ErrorAction SilentlyContinue)) {
    function Expand-Archive {
        [CmdletBinding()]
        param([string]$LiteralPath, [string]$DestinationPath, [switch]$Force)
        if (-not (Test-Path -LiteralPath $DestinationPath)) { New-Item -ItemType Directory -Force -Path $DestinationPath | Out-Null }
        try {
            Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction Stop
            [System.IO.Compression.ZipFile]::ExtractToDirectory($LiteralPath, $DestinationPath)
        } catch {
            $shell = New-Object -ComObject Shell.Application
            $zip = $shell.NameSpace($LiteralPath)
            $shell.NameSpace($DestinationPath).CopyHere($zip.Items(), 0x614)
            for ($i = 0; $i -lt 60; $i++) {
                if (@(Get-ChildItem -LiteralPath $DestinationPath -ErrorAction SilentlyContinue).Count -ge $zip.Items().Count) { break }
                Start-Sleep -Seconds 1
            }
        }
    }
}

function Write-DbgWinget {
    # Depuracao: grava direto em arquivo (fora do redirecionamento de saida), para ver ate onde o codigo chegou
    param([string]$Msg)
    try { [IO.File]::AppendAllText((Join-Path $env:TEMP 'assistente_debug_winget.log'), ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  [' + $PID + '] ' + $Msg + "`r`n")) } catch {}
}

function Invoke-ProcessWithTimeout {
    param(
        [string]$FilePath,
        [string]$ArgumentList = "",
        [int]$TimeoutSeconds = 180
    )
    try {
        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = $FilePath
        $psi.Arguments = $ArgumentList
        $psi.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden
        $psi.CreateNoWindow = $true
        $psi.UseShellExecute = $false

        Write-DbgWinget ("Iniciando processo: " + $FilePath + ' ' + $ArgumentList)
        $proc = [System.Diagnostics.Process]::Start($psi)
        Write-DbgWinget ("processo filho iniciado, PID " + $proc.Id)
        if (-not $proc.WaitForExit($TimeoutSeconds * 1000)) {
            Write-Host "##INFO Tempo limite ($($TimeoutSeconds)s) atingido para $([IO.Path]::GetFileName($FilePath)). Encerrando processo para nao travar..."
            try { $proc.Kill() } catch {}
            return 1460
        }
        Write-DbgWinget ("processo filho terminou, codigo " + $proc.ExitCode)
        return [int]$proc.ExitCode
    } catch {
        Write-DbgWinget ("Invoke-ProcessWithTimeout excecao: " + $_.Exception.Message)
        return 1
    }
}

function Invoke-WingetIsolado {
    # Roda o winget dentro de um processo PowerShell descartavel e devolve o codigo de saida dele.
    # Neste Windows o processo que chama o winget costuma morrer pouco depois: assim quem morre e o descartavel,
    # e a logica da instalacao (alternativas e verificacoes) continua viva.
    param([string]$FilePath, [string]$ArgumentList, [int]$TimeoutSeconds = 180)
    $id = [guid]::NewGuid().ToString('N')
    $ps1 = Join-Path $env:TEMP ('wg_' + $id + '.ps1')
    $res = Join-Path $env:TEMP ('wg_' + $id + '.res')
    try {
        $fp = $FilePath.Replace("'", "''"); $ar = ([string]$ArgumentList).Replace("'", "''"); $rs = $res.Replace("'", "''")
        $corpo = @(
            '$ec = 1',
            'try {',
            '    $psi = New-Object System.Diagnostics.ProcessStartInfo',
            "    `$psi.FileName = '$fp'",
            "    `$psi.Arguments = '$ar'",
            '    $psi.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden',
            '    $psi.CreateNoWindow = $true',
            '    $psi.UseShellExecute = $false',
            '    $pr = [System.Diagnostics.Process]::Start($psi)',
            '    $pr.WaitForExit()',
            '    $ec = [int]$pr.ExitCode',
            '} catch { }',
            "[IO.File]::WriteAllText('$rs', [string]`$ec)"
        ) -join "`r`n"
        [IO.File]::WriteAllText($ps1, $corpo, (New-Object System.Text.UTF8Encoding($true)))
        Write-DbgWinget ("winget isolado: " + $FilePath + ' ' + $ArgumentList)
        $p = Start-Process powershell -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -File "' + $ps1 + '"') -WindowStyle Hidden -PassThru -ErrorAction Stop
        $ini = Get-Date; $fim = $false
        while (-not $fim) {
            if (Test-Path -LiteralPath $res) { $fim = $true; break }
            if ($p.HasExited) { Start-Sleep -Milliseconds 400; $fim = $true; break }
            if (((Get-Date) - $ini).TotalSeconds -gt $TimeoutSeconds) {
                try { taskkill /T /F /PID $p.Id 2>$null | Out-Null } catch {}
                Write-DbgWinget 'winget isolado: tempo esgotado'
                return 1460
            }
            Start-Sleep -Milliseconds 400
        }
        if (Test-Path -LiteralPath $res) {
            $c = 1
            [void][int]::TryParse(([IO.File]::ReadAllText($res)).Trim(), [ref]$c)
            Write-DbgWinget ("winget isolado: retornou " + $c)
            return $c
        }
        # o processo descartavel morreu sem resultado: espera o winget que ele deixou rodando terminar
        Write-DbgWinget 'winget isolado: o processo descartavel terminou sem resultado; esperando o winget terminar'
        $gasto = [int](((Get-Date) - $ini).TotalSeconds)
        $lim = (Get-Date).AddSeconds([Math]::Max(30, ($TimeoutSeconds - $gasto)))
        Start-Sleep -Seconds 2
        while (((Get-Date) -lt $lim) -and (Get-Process -Name winget -ErrorAction SilentlyContinue)) { Start-Sleep -Seconds 2 }
        return -2
    } catch {
        Write-DbgWinget ('winget isolado: excecao ' + $_.Exception.Message)
        return 1
    } finally {
        Remove-Item -LiteralPath $ps1 -Force -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $res -Force -ErrorAction SilentlyContinue
    }
}

function Write-EventosDeFalha {
    # Quando o processo de uma etapa morre sem aviso: registra no arquivo de depuracao o que o Windows anotou nesse intervalo
    # (erros de aplicativo e bloqueios/avisos do Microsoft Defender).
    param([datetime]$Desde)
    try {
        $filtros = @(
            @{ LogName = 'Application'; Level = 1, 2; StartTime = $Desde },
            @{ LogName = 'Microsoft-Windows-Windows Defender/Operational'; Id = 1116, 1117, 1121, 1122, 1123, 1124, 5007; StartTime = $Desde }
        )
        foreach ($f in $filtros) {
            $evs = @(Get-WinEvent -FilterHashtable $f -MaxEvents 5 -ErrorAction SilentlyContinue)
            foreach ($e in $evs) {
                $m = ([string]$e.Message -replace '\s+', ' ')
                if ($m.Length -gt 220) { $m = $m.Substring(0, 220) }
                Write-DbgWinget ("EVENTO [" + $f.LogName + "] id " + $e.Id + " " + $e.ProviderName + ": " + $m)
            }
        }
    } catch {}
}

function Test-EtapaConcluida {
    # Confere no proprio sistema se a etapa chegou a ser instalada. Devolve $true, $false ou $null (sem verificacao para a etapa).
    param([string]$Comando)
    try {
        if ($Comando -match 'Install-GamerVCRedist') {
            $x64 = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64' -ErrorAction SilentlyContinue).Installed
            $x86 = (Get-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\VisualStudio\14.0\VC\Runtimes\x86' -ErrorAction SilentlyContinue).Installed
            return (($x64 -eq 1) -and ($x86 -eq 1))
        }
        if ($Comando -match 'Install-GamerDirectX') {
            foreach ($arq in @("$env:windir\System32\d3dx9_43.dll", "$env:windir\SysWOW64\d3dx9_43.dll", "$env:windir\System32\xinput1_3.dll", "$env:windir\SysWOW64\xinput1_3.dll")) {
                if (-not (Test-Path -LiteralPath $arq)) { return $false }
            }
            return $true
        }
    } catch { return $false }
    return $null
}

function Invoke-EtapaIsolada {
    # Roda uma etapa em um processo PowerShell separado. Se esse processo morrer de forma inesperada
    # (por exemplo, um instalador fechando processos), tenta de novo uma vez e as proximas etapas continuam.
    param([string]$Comando)
    $hf = $env:ASSIST_HELPERS_FILE
    if (-not $hf -or -not (Test-Path -LiteralPath $hf)) { Invoke-Expression $Comando; return }
    $maxTent = 2
    for ($tent = 1; $tent -le $maxTent; $tent++) {
        $id = [guid]::NewGuid().ToString('N')
        $ps1 = Join-Path $env:TEMP ("etapa_" + $id + ".ps1")
        $out = Join-Path $env:TEMP ("etapa_" + $id + ".txt")
        $hfEsc = $hf.Replace("'", "''")
        $outEsc = $out.Replace("'", "''")
        $outErr = $out + '.err'
        $outErrEsc = $outErr.Replace("'", "''")
        $ovr = (@(
            'function Write-Host {',
            '    param([Parameter(Position = 0, ValueFromRemainingArguments = $true)] $Objs, $ForegroundColor, $BackgroundColor, [switch]$NoNewline, $Separator)',
            '    $t = (@($Objs) -join " ") + "`r`n"',
            '    for ($i = 0; $i -lt 4; $i++) { try { [IO.File]::AppendAllText(''__OUT__'', $t); break } catch { Start-Sleep -Milliseconds 60 } }',
            '}'
        ) -join "`r`n").Replace('__OUT__', $outEsc)
        $linhas = @(
            ". '$hfEsc'",
            $ovr,
            'Register-EngineEvent -SourceIdentifier PowerShell.Exiting -Action { Write-DbgWinget "PowerShell.Exiting: o host do PowerShell encerrou normalmente" } | Out-Null',
            '$global:LASTEXITCODE = 0; $global:ErrCode = 0; $global:ErrDet = [string]::Empty',
            ('try { ' + $Comando + ' } catch { Write-Host ("##INFO Excecao: " + $_.Exception.Message); $global:LASTEXITCODE = 19 }'),
            'Write-Host ("##ETAPA_FIM|" + [int]$global:LASTEXITCODE + "|" + [int]$global:ErrCode + "|" + ([string]$global:ErrDet -replace "\|", " "))',
            'Write-DbgWinget "fim normal do script da etapa"'
        )
        $corpo = "& {`r`n" + ($linhas -join "`r`n") + "`r`n} *> '$outErrEsc'"
        $p = $null
        # 2a tentativa: se a 1a morreu, roda sem o WinGet (vai direto para as alternativas de download)
        if ($tent -ge 2) { $env:ASSIST_SEM_WINGET = '1'; Write-Host "##INFO Tentando de novo sem o WinGet (alternativas de download direto)..." } else { $env:ASSIST_SEM_WINGET = '' }
        Write-DbgWinget "etapa '$Comando' tentativa ${tent}: iniciando processo"
        try {
            [IO.File]::WriteAllText($ps1, $corpo, (New-Object System.Text.UTF8Encoding($true)))
            $p = Start-Process powershell -ArgumentList ("-NoProfile -ExecutionPolicy Bypass -STA -File `"$ps1`"") -WindowStyle Hidden -PassThru -ErrorAction Stop
        } catch {
            $env:ASSIST_SEM_WINGET = ''
            Remove-Item -LiteralPath $ps1 -Force -ErrorAction SilentlyContinue
            Invoke-Expression $Comando
            return
        }
        $env:ASSIST_SEM_WINGET = ''
        $lido = 0; $fim = $null; $ini = Get-Date; $sair = $false
        while (-not $sair) {
            if ($p.HasExited) { $sair = $true; Start-Sleep -Milliseconds 200 }
            elseif (((Get-Date) - $ini).TotalMinutes -gt 30) {
                Write-Host "##INFO Tempo maximo da etapa atingido (30 min). Encerrando."
                try { $p.Kill() } catch {}
                $sair = $true
            }
            $lin = @(Get-Content -LiteralPath $out -ErrorAction SilentlyContinue)
            for ($k = $lido; $k -lt $lin.Count; $k++) {
                $l = "$($lin[$k])".Trim()
                if ($l -match '^##ETAPA_FIM\|(-?\d+)\|(-?\d+)\|(.*)$') { $fim = @{ Code = [int]$matches[1]; Err = [int]$matches[2]; Det = $matches[3] } }
                elseif ($l -match '^##') { Write-Host $l }
            }
            $lido = $lin.Count
            if (-not $sair) { Start-Sleep -Milliseconds 700 }
        }
        $codSaida = $null
        try { $codSaida = [int]$p.ExitCode } catch {}
        $cauda = ''
        if (-not $fim) { try { $cauda = (@(Get-Content -LiteralPath $outErr -Tail 4 -ErrorAction SilentlyContinue) -join ' / '); if ($cauda.Length -gt 300) { $cauda = $cauda.Substring(0, 300) } } catch {} }
        Remove-Item -LiteralPath $ps1 -Force -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $out -Force -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $outErr -Force -ErrorAction SilentlyContinue
        if ($fim) {
            $global:LASTEXITCODE = $fim.Code; $global:ErrCode = $fim.Err; $global:ErrDet = $fim.Det
            return
        }
        $hex = ''
        if ($null -ne $codSaida) { try { $hex = ' (0x' + ('{0:X8}' -f [BitConverter]::ToUInt32([BitConverter]::GetBytes([int]$codSaida), 0)) + ')' } catch {} }
        Write-DbgWinget "etapa '$Comando' tentativa ${tent}: processo terminou sem resultado, codigo $codSaida"
        Write-Host ("##INFO A etapa foi encerrada de forma inesperada (tentativa " + $tent + " de " + $maxTent + "). Codigo de saida do processo: " + $codSaida + $hex)
        if ($cauda) { Write-Host ("##INFO Ultimas linhas da etapa: " + $cauda) }
        Write-EventosDeFalha $ini
        if ((Test-EtapaConcluida $Comando) -eq $true) {
            Write-Host "##INFO O sistema confirma que a instalacao foi concluida."
            $global:LASTEXITCODE = 0
            return
        }
    }
    if ($null -ne (Test-EtapaConcluida $Comando)) {
        Write-Host "##INFO Conferindo se a instalacao termina mesmo assim (ate 60 s)..."
        $lim = (Get-Date).AddSeconds(60)
        while ((Get-Date) -lt $lim) {
            if ((Test-EtapaConcluida $Comando) -eq $true) { Write-Host "##INFO Instalacao confirmada."; $global:LASTEXITCODE = 0; return }
            Start-Sleep -Seconds 3
        }
    }
    $global:LASTEXITCODE = 1
    Set-Falha 19 ("$Comando (o processo da etapa foi encerrado de forma inesperada)")
}

function Test-Internet {
    if ($global:NetOk) { return $true }
    foreach ($h in @('https://www.msftconnecttest.com/connecttest.txt', 'https://aka.ms/getwinget', 'https://www.google.com/generate_204')) {
        try {
            $null = Invoke-WebRequest -Uri $h -UseBasicParsing -TimeoutSec 8 -ErrorAction Stop
            $global:NetOk = $true
            return $true
        } catch {}
    }
    return $false
}

function Test-OsWinget {
    # WinGet exige Windows 10 1809 (build 17763) ou superior; Windows 11 (22000+) tambem serve
    $b = 0
    if ($env:WIN_BUILD) { [void][int]::TryParse($env:WIN_BUILD, [ref]$b) }
    if ($b -eq 0) { try { $b = [int][Environment]::OSVersion.Version.Build } catch {} }
    return ($b -ge 17763)
}

function Get-WingetExecutable {
    $wingetCommand = Get-Command winget.exe -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($wingetCommand -and $wingetCommand.Source -and (Test-Path -LiteralPath $wingetCommand.Source)) { return $wingetCommand.Source }
    try {
        $appInstaller = Get-AppxPackage -Name Microsoft.DesktopAppInstaller -ErrorAction SilentlyContinue | Sort-Object Version -Descending | Select-Object -First 1
        if ($appInstaller -and $appInstaller.InstallLocation) {
            $candidate = Join-Path $appInstaller.InstallLocation 'winget.exe'
            if (Test-Path -LiteralPath $candidate) { return $candidate }
        }
    } catch {}
    try {
        $wa = Join-Path $env:ProgramFiles 'WindowsApps'
        $c = Get-ChildItem -Path (Join-Path $wa 'Microsoft.DesktopAppInstaller_*_8wekyb3d8bbwe\winget.exe') -ErrorAction SilentlyContinue | Sort-Object FullName -Descending | Select-Object -First 1
        if ($c) { return $c.FullName }
    } catch {}
    $alias = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
    if (Test-Path -LiteralPath $alias) { return $alias }
    return $null
}

function Install-WinGetPacote {
    # Metodo 2: baixa o App Installer (msixbundle) e as dependencias (VCLibs e UI.Xaml) e instala
    $tmp = Join-Path $env:TEMP ('wg_' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Force -Path $tmp | Out-Null
    try {
        $arch = 'x64'
        if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64' -or $env:PROCESSOR_ARCHITEW6432 -eq 'ARM64') { $arch = 'arm64' }
        elseif (-not (Test-Os64)) { $arch = 'x86' }
        $deps = @()
        $vclibs = Join-Path $tmp 'VCLibs.appx'
        if (Download-FileSafe -Uri ("https://aka.ms/Microsoft.VCLibs.$arch.14.00.Desktop.appx") -OutFile $vclibs -TimeoutSec 120 -MinBytes 100000) { $deps += $vclibs }
        $xaml = Join-Path $tmp 'UIXaml.appx'
        if (Download-FileSafe -Uri ("https://github.com/microsoft/microsoft-ui-xaml/releases/download/v2.8.6/Microsoft.UI.Xaml.2.8.$arch.appx") -OutFile $xaml -TimeoutSec 120 -MinBytes 100000) { $deps += $xaml }
        $bundle = Join-Path $tmp 'WinGet.msixbundle'
        if (-not (Download-FileSafe -Uri 'https://aka.ms/getwinget' -OutFile $bundle -TimeoutSec 180 -MinBytes 1000000)) {
            Write-Host "##INFO Nao consegui baixar o App Installer (aka.ms/getwinget)."
            return
        }
        try {
            if ($deps.Count -gt 0) { $null = Add-AppxPackage -Path $bundle -DependencyPath $deps -ErrorAction Stop }
            else { $null = Add-AppxPackage -Path $bundle -ErrorAction Stop }
        } catch {
            Write-Host ("##INFO Add-AppxPackage: " + ($_.Exception.Message -replace '\s+', ' '))
            try { $null = Add-AppxPackage -Path $bundle -ErrorAction Stop } catch {}
        }
    } finally {
        Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
}

function Install-WinGetViaModulo {
    # Metodo 3: modulo oficial Microsoft.WinGet.Client (Repair-WinGetPackageManager)
    try {
        Write-Host "##INFO Metodo 3: modulo Microsoft.WinGet.Client..."
        Set-SafeTls
        if (-not (Get-PackageProvider -Name NuGet -ErrorAction SilentlyContinue)) {
            Install-PackageProvider -Name NuGet -MinimumVersion 2.8.5.201 -Force -ErrorAction Stop | Out-Null
        }
        Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery -Scope AllUsers -ErrorAction Stop | Out-Null
        Import-Module Microsoft.WinGet.Client -ErrorAction Stop
        Repair-WinGetPackageManager -AllUsers -ErrorAction Stop | Out-Null
    } catch {
        Write-Host ("##INFO Metodo 3 falhou: " + ($_.Exception.Message -replace '\s+', ' '))
    }
}

function Ensure-WinGetInstalled {
    # Devolve $true se o WinGet esta pronto. O resultado fica guardado para nao repetir tentativas.
    if ($global:WingetPronto) { return $true }
    if ($global:WingetFalhou) { return $false }

    $wg = Get-WingetExecutable
    if (-not $wg) {
        if (-not (Test-OsWinget)) {
            Write-Host "##INFO WinGet exige Windows 10 1809 ou superior. Vou usar a tabela de programas (download direto)."
            Write-ErroLog "ERRO 3 (WINGET_AUSENTE): Windows build $($env:WIN_BUILD) sem suporte a WinGet"
            $global:WingetFalhou = $true
            return $false
        }
        Write-Host "##INFO WinGet nao detectado. Instalando o recurso (App Installer) antes dos programas..."
        if (-not (Test-Internet)) {
            Write-Host "##INFO [ERRO 2] Sem internet: nao da para baixar o WinGet."
            Write-ErroLog "ERRO 2 (SEM_INTERNET): nao foi possivel instalar o WinGet"
            $global:WingetFalhou = $true
            return $false
        }
        Write-Host "##INFO Metodo 1: registrando o App Installer que ja vem no Windows..."
        try { $null = Add-AppxPackage -RegisterByFamilyName -MainPackage 'Microsoft.DesktopAppInstaller_8wekyb3d8bbwe' -ErrorAction Stop } catch {}
        $wg = Get-WingetExecutable
        if (-not $wg) {
            Write-Host "##INFO Metodo 2: baixando App Installer + dependencias..."
            Install-WinGetPacote | Out-Null
            $wg = Get-WingetExecutable
        }
        if (-not $wg) {
            Install-WinGetViaModulo | Out-Null
            $wg = Get-WingetExecutable
        }
        if (-not $wg) {
            Write-Host "##INFO [ERRO 3] Nao foi possivel instalar o WinGet. Usando a tabela de programas (download direto)."
            Write-ErroLog "ERRO 3 (WINGET_AUSENTE): as 3 tentativas de instalar o WinGet falharam"
            $global:WingetFalhou = $true
            return $false
        }
        Write-Host "##INFO WinGet instalado com sucesso!"
    }
    $global:WingetPronto = $true
    # atualiza o catalogo uma unica vez por execucao
    $null = Invoke-WingetIsolado -FilePath $wg -ArgumentList 'source update --disable-interactivity' -TimeoutSeconds 90
    return $true
}

function Invoke-WingetSafe {
    param([string]$Id, [int]$TimeoutSeconds = 180, [switch]$PorNome)
    if ($env:ASSIST_SEM_WINGET -eq '1') { Write-Host "##INFO WinGet pulado nesta tentativa ($Id): usando as alternativas de download direto."; return 1 }
    Write-DbgWinget "Invoke-WingetSafe id=$Id"
    [void](Ensure-WinGetInstalled)
    if (-not $global:WingetPronto) { return 1 }
    $wg = Get-WingetExecutable
    if (-not $wg) { return 1 }
    $alvo = "--id $Id"
    if ($PorNome) { $alvo = "--name `"$Id`"" }
    $wgArgs = "install --exact $alvo --source winget --silent --accept-package-agreements --accept-source-agreements --disable-interactivity"
    Write-DbgWinget "chamando winget: $wg $wgArgs"
    $code = Invoke-WingetIsolado -FilePath $wg -ArgumentList $wgArgs -TimeoutSeconds $TimeoutSeconds
    Write-DbgWinget "winget retornou $code"
    # catalogo quebrado: reseta as fontes uma vez e tenta de novo
    if (@(-1978335221, -1978335217, -1978335211) -contains $code -and -not $global:WingetFontesReset) {
        $global:WingetFontesReset = $true
        Write-Host "##INFO Catalogo do WinGet com problema (ERRO 4). Reiniciando as fontes e tentando de novo..."
        $null = Invoke-WingetIsolado -FilePath $wg -ArgumentList 'source reset --force --disable-interactivity' -TimeoutSeconds 60
        $null = Invoke-WingetIsolado -FilePath $wg -ArgumentList 'source update --disable-interactivity' -TimeoutSeconds 90
        $code = Invoke-WingetIsolado -FilePath $wg -ArgumentList $wgArgs -TimeoutSeconds $TimeoutSeconds
    }
    # falha de rede: tenta de novo (ate 3 vezes no total)
    $tent = 1
    while ((@(-2147012889, -2147012894, -2147012867, -1978335224) -contains $code) -and $tent -lt 3) {
        $tent++
        Write-Host "##INFO Falha de rede no WinGet (codigo $code). Tentativa $tent de 3 em 8s..."
        Start-Sleep -Seconds 8
        $code = Invoke-WingetIsolado -FilePath $wg -ArgumentList $wgArgs -TimeoutSeconds $TimeoutSeconds
    }
    Write-Host "##INFO WinGet ($Id): codigo de saida $code"
    return $code
}

function Test-RebootPending {
    foreach ($k in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending', 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')) {
        if (Test-Path -LiteralPath $k) { return $true }
    }
    try {
        $v = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction Stop).PendingFileRenameOperations
        if ($v) { return $true }
    } catch {}
    return $false
}

function Invoke-PreCheck {
    # Checagem previa (somente leitura): internet, disco, reinicio pendente, WinGet e versao do Windows
    $cod = 0
    Write-Host "##INFO Checagem previa do computador..."
    Write-Host ("##INFO [OK] Windows: " + $env:WIN_NOME + " (build " + $env:WIN_BUILD + ")")
    if (Test-Internet) { Write-Host "##INFO [OK] Internet conectada." }
    else { Write-Host "##INFO [X] Sem internet (ERRO 2). Sem rede os programas nao serao baixados."; Write-ErroLog "ERRO 2 (SEM_INTERNET): checagem previa"; if (-not $cod) { $cod = 2 } }
    try {
        $dr = New-Object System.IO.DriveInfo($env:SystemDrive)
        $gb = [Math]::Round($dr.AvailableFreeSpace / 1GB, 1)
        if ($gb -lt 10) { Write-Host ("##INFO [X] Disco " + $env:SystemDrive + " com so " + $gb + " GB livres (ERRO 18). Libere pelo menos 10 GB."); Write-ErroLog "ERRO 18 (DISCO_CHEIO): checagem previa, $gb GB livres"; if (-not $cod) { $cod = 18 } }
        else { Write-Host ("##INFO [OK] Disco " + $env:SystemDrive + ": " + $gb + " GB livres.") }
    } catch {}
    if (Test-RebootPending) { Write-Host "##INFO [!] Reinicio pendente no Windows (ERRO 16). Recomendo reiniciar antes de instalar." }
    else { Write-Host "##INFO [OK] Nenhum reinicio pendente." }
    if (Get-WingetExecutable) { Write-Host "##INFO [OK] WinGet encontrado." }
    else { Write-Host "##INFO [!] WinGet ausente: sera instalado automaticamente antes do primeiro programa (ERRO 3 se falhar)." }
    if ($cod -ne 0) { Set-Falha $cod "checagem previa" } else { $global:LASTEXITCODE = 0 }
}

function Get-DriversEmUso {
    # Separa os drivers de terceiros (oemNN.inf) em: EM USO (dispositivo presente e funcionando) e IGNORADOS
    $todos = @()
    try { $todos = @(Get-WindowsDriver -Online -ErrorAction Stop) } catch {}
    $status = @{}
    try { foreach ($d in @(Get-PnpDevice -PresentOnly -ErrorAction Stop)) { $status[([string]$d.InstanceId).ToUpper()] = [string]$d.Status } } catch {}
    $emUso = @{}
    $comErro = @{}
    try {
        foreach ($x in @(Get-CimInstance Win32_PnPSignedDriver -ErrorAction Stop)) {
            if (-not $x.InfName -or $x.InfName -notmatch '^oem\d+\.inf$') { continue }
            $inf = $x.InfName.ToLower()
            $st = $status[([string]$x.DeviceID).ToUpper()]
            if ($st -eq 'OK') { if (-not $emUso.ContainsKey($inf)) { $emUso[$inf] = $x } }
            elseif ($st) { $comErro[$inf] = $x }
        }
    } catch {}
    $usar = @(); $ignorar = @()
    foreach ($t in $todos) {
        $inf = ([string]$t.Driver).ToLower()
        if ($emUso.ContainsKey($inf)) {
            $usar += [pscustomobject]@{ Inf = $inf; Dispositivo = [string]$emUso[$inf].DeviceName; Provedor = [string]$t.ProviderName; Classe = [string]$t.ClassName; Versao = [string]$t.Version; Motivo = '' }
        } else {
            $motivo = 'sem dispositivo ativo (hardware ausente ou versao antiga)'
            if ($comErro.ContainsKey($inf)) { $motivo = 'dispositivo com erro (nao esta funcionando)' }
            $ignorar += [pscustomobject]@{ Inf = $inf; Dispositivo = ''; Provedor = [string]$t.ProviderName; Classe = [string]$t.ClassName; Versao = [string]$t.Version; Motivo = $motivo }
        }
    }
    return [pscustomobject]@{ Usar = $usar; Ignorar = $ignorar; Total = $todos.Count }
}

function Backup-DriversFiltrado {
    # Exporta somente os drivers em uso e funcionando (pnputil /export-driver, um pacote por vez). Devolve $true se deu certo.
    param([string]$Dest)
    Write-Host "##INFO Analisando quais drivers estao em uso e funcionando..."
    $r = Get-DriversEmUso
    if (@($r.Usar).Count -eq 0) { Write-Host "##INFO Nao consegui identificar os drivers em uso."; return $false }
    Write-Host ("##INFO Drivers de terceiros instalados: {0} | em uso e funcionando: {1} | ignorados: {2}" -f $r.Total, @($r.Usar).Count, @($r.Ignorar).Count)
    $pnp = Join-Path $env:SystemRoot 'System32\pnputil.exe'
    $ok = 0; $falhou = 0; $salvos = @()
    foreach ($i in @($r.Usar)) {
        $classe = $i.Classe; if (-not $classe) { $classe = 'Driver' }
        $nome = (('{0}_{1}_{2}' -f $i.Inf.Replace('.inf', ''), $classe, $i.Provedor) -replace '[^\w\-\.]+', '_').Trim('_')
        if ($nome.Length -gt 80) { $nome = $nome.Substring(0, 80) }
        $pasta = Join-Path $Dest $nome
        try { New-Item -ItemType Directory -Force -Path $pasta | Out-Null } catch {}
        $c = Invoke-ProcessWithTimeout -FilePath $pnp -ArgumentList ("/export-driver " + $i.Inf + " `"$pasta`"") -TimeoutSeconds 120
        if ($c -eq 0) { $ok++; $salvos += $i } else { $falhou++; Write-Host ("##INFO Nao foi possivel exportar " + $i.Inf + " (codigo " + $c + ")") }
        if ((($ok + $falhou) % 10) -eq 0) { Write-Host ("##INFO Exportados " + ($ok + $falhou) + " de " + @($r.Usar).Count + "...") }
    }
    if ($ok -eq 0) {
        Get-ChildItem -LiteralPath $Dest -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
        return $false
    }
    $linhas = @("Backup de drivers - Assistente de Formatacao", "PC: $env:COMPUTERNAME", ("Data: {0:dd/MM/yyyy HH:mm}" -f (Get-Date)), "Modo: Essencial (somente drivers em uso e funcionando)", "Drivers salvos: $ok", "Ignorados: " + @($r.Ignorar).Count, "", "[SALVOS]")
    foreach ($i in $salvos) { $linhas += ("{0} | {1} | {2} | {3} | {4}" -f $i.Inf, $i.Dispositivo, $i.Provedor, $i.Classe, $i.Versao) }
    $linhas += ""; $linhas += "[IGNORADOS]"
    foreach ($i in @($r.Ignorar)) { $linhas += ("{0} | {1} | {2} | {3} | {4}" -f $i.Inf, $i.Provedor, $i.Classe, $i.Versao, $i.Motivo) }
    try { Set-Content -LiteralPath (Join-Path $Dest '_BACKUP_DRIVERS.txt') -Value $linhas -Encoding UTF8 } catch {}
    $msg = "Backup concluido: $ok drivers em uso salvos em $Dest"
    if ($falhou -gt 0) { $msg += " ($falhou nao puderam ser exportados)" }
    Write-Host ("##INFO " + $msg)
    $global:LASTEXITCODE = 0
    return $true
}

function Backup-Drivers {
    # Salva os drivers de terceiros na pasta escolhida. Modo Filtrado = so os que estao em uso e funcionando; Completo = todos.
    param([string]$Destino = '', [string]$Modo = 'Completo')
    if ($Destino) {
        $drive = [IO.Path]::GetPathRoot($Destino)
        $dest = ("{0}\Drivers_{1}_{2:yyyyMMdd_HHmm}" -f $Destino.TrimEnd('\'), $env:COMPUTERNAME, (Get-Date))
    } else {
        $drive = $env:BATDRIVE
        if (-not $drive) { $drive = $env:SystemDrive }
        $dest = ("{0}\Backup_Drivers\{1}_{2:yyyyMMdd_HHmm}" -f $drive, $env:COMPUTERNAME, (Get-Date))
    }
    if ($drive -and ($drive.TrimEnd('\') -ieq $env:SystemDrive)) {
        Write-Host "##INFO AVISO: o backup esta indo para o mesmo disco do Windows. Antes de formatar, copie a pasta para um pendrive ou HD externo."
    }
    try { New-Item -ItemType Directory -Force -Path $dest | Out-Null }
    catch { Set-Falha 22 ("nao foi possivel criar " + $dest); return }

    if ($Modo -eq 'Filtrado') {
        if (Backup-DriversFiltrado -Dest $dest) { return }
        Write-Host "##INFO O filtro nao funcionou neste PC. Fazendo o backup completo..."
    }

    Write-Host "##INFO Exportando todos os drivers (FULL) para: $dest (pode demorar alguns minutos)..."
    $code = Invoke-ProcessWithTimeout -FilePath (Get-DismPath) -ArgumentList ("/Online /Export-Driver /Destination:`"$dest`"") -TimeoutSeconds 900
    $qtd = @(Get-ChildItem -LiteralPath $dest -Recurse -Filter *.inf -ErrorAction SilentlyContinue).Count
    if ($code -eq 0 -and $qtd -gt 0) {
        try { Set-Content -LiteralPath (Join-Path $dest '_BACKUP_DRIVERS.txt') -Value @("Backup de drivers - Assistente de Formatacao", "PC: $env:COMPUTERNAME", ("Data: {0:dd/MM/yyyy HH:mm}" -f (Get-Date)), "Modo: FULL (todos os drivers de terceiros)", "Drivers: $qtd") -Encoding UTF8 } catch {}
        Write-Host "##INFO Backup concluido: $qtd drivers salvos em $dest"
        $global:LASTEXITCODE = 0
    } elseif ($code -eq 1460) {
        Set-Falha 7 "backup de drivers"
    } elseif ($code -eq 0) {
        Set-Falha 22 "nenhum driver de terceiros foi encontrado para exportar"
    } else {
        $e = Convert-RawToErr $code
        if ($e -eq 19) { $e = 22 }
        Set-Falha $e ("backup de drivers (codigo $code)")
    }
}

function Restore-Drivers {
    # Reinstala os drivers de um backup (pnputil). Se nenhuma pasta for informada, usa o backup mais recente encontrado.
    param([string]$Origem = '')
    $marca = '_BACKUP_DRIVERS.txt'
    $fonte = $null
    if ($Origem) {
        if (-not (Test-Path -LiteralPath $Origem)) { Set-Falha 23 "pasta nao encontrada: $Origem"; return }
        if (Test-Path -LiteralPath (Join-Path $Origem $marca)) { $fonte = $Origem }
        else {
            $subs = @(Get-ChildItem -LiteralPath $Origem -Directory -ErrorAction SilentlyContinue | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName $marca) } | Sort-Object LastWriteTime -Descending)
            if ($subs.Count -gt 0) {
                $fonte = $subs[0].FullName
                Write-Host "##INFO A pasta escolhida tem varios backups. Usando o mais recente: $fonte"
            } elseif (@(Get-ChildItem -LiteralPath $Origem -Recurse -Filter *.inf -ErrorAction SilentlyContinue).Count -gt 0) {
                $fonte = $Origem
            } else {
                Set-Falha 23 "a pasta escolhida nao tem drivers (.inf): $Origem"; return
            }
        }
    } else {
        $raizes = @()
        if ($env:BATDRIVE) { $raizes += ($env:BATDRIVE + '\Backup_Drivers') }
        foreach ($d in @(Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
            $p = Join-Path $d.Root 'Backup_Drivers'
            if ($raizes -notcontains $p) { $raizes += $p }
        }
        $pastas = @()
        foreach ($r in $raizes) {
            if (Test-Path -LiteralPath $r) { $pastas += @(Get-ChildItem -LiteralPath $r -Directory -ErrorAction SilentlyContinue) }
        }
        $pastas = @($pastas | Where-Object { @(Get-ChildItem -LiteralPath $_.FullName -Recurse -Filter *.inf -ErrorAction SilentlyContinue).Count -gt 0 } | Sort-Object LastWriteTime -Descending)
        if ($pastas.Count -eq 0) { Set-Falha 23 "nenhuma pasta Backup_Drivers com drivers foi encontrada"; return }
        $fonte = $pastas[0].FullName
    }
    Write-Host "##INFO Restaurando drivers de: $fonte (pode demorar alguns minutos)..."
    $pnp = Join-Path $env:SystemRoot 'System32\pnputil.exe'
    $code = Invoke-ProcessWithTimeout -FilePath $pnp -ArgumentList ("/add-driver `"$fonte\*.inf`" /subdirs /install") -TimeoutSeconds 1800
    if ($code -eq 0) {
        Write-Host "##INFO Drivers restaurados com sucesso."
        $global:LASTEXITCODE = 0
    } elseif ($code -eq 3010) {
        Write-Host "##INFO Drivers instalados. Reinicie o computador para concluir."
        $global:LASTEXITCODE = 0
    } elseif ($code -eq 1460) {
        Set-Falha 7 "restauracao de drivers"
    } else {
        Set-Falha 23 ("pnputil retornou codigo $code (alguns drivers podem nao ser compativeis com este PC)")
    }
}

function Resolve-UrlRawGitHub([string]$Url) {
    # Aceita o link normal do GitHub (.../blob/...) e converte para o link direto (raw)
    $u = $Url.Trim()
    if ($u -match '^https?://github\.com/([^/]+)/([^/]+)/blob/(.+)$') {
        return ("https://raw.githubusercontent.com/{0}/{1}/{2}" -f $Matches[1], $Matches[2], $Matches[3])
    }
    return $u
}

function Set-GtaWallpaper {
    # Baixa a imagem do tema GTA 6 (GitHub), guarda na pasta Imagens do usuario e aplica como papel de parede
    param([string]$Url = '')
    $global:LASTEXITCODE = 0
    if (-not $Url) {
        Set-Falha 24 "link da imagem nao configurado (variavel GtaImagemUrl)"
        return
    }
    $Url = Resolve-UrlRawGitHub $Url
    $dir = [Environment]::GetFolderPath('MyPictures')
    if (-not $dir) { $dir = Join-Path $env:USERPROFILE 'Pictures' }
    try { if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null } } catch {}
    $nome = 'GTA6_Wallpaper.jpg'
    try {
        $n = [IO.Path]::GetFileName(([Uri]$Url).AbsolutePath)
        if ($n -and $n -match '\.(jpg|jpeg|png|bmp)$') { $nome = [Uri]::UnescapeDataString($n) }
    } catch {}
    $arq = Join-Path $dir $nome

    $baixou = $false
    if (Test-Internet) {
        $tmp = $arq + '.baixando'
        if (Download-FileSafe -Uri $Url -OutFile $tmp -TimeoutSec 60 -MinBytes 20000) {
            $eImagem = $false
            try {
                $fs = [IO.File]::OpenRead($tmp); $cab = New-Object byte[] 4; [void]$fs.Read($cab, 0, 4); $fs.Close()
                $eImagem = (($cab[0] -eq 0xFF -and $cab[1] -eq 0xD8) -or ($cab[0] -eq 0x89 -and $cab[1] -eq 0x50) -or ($cab[0] -eq 0x42 -and $cab[1] -eq 0x4D))
            } catch {}
            if ($eImagem) { Move-Item -LiteralPath $tmp -Destination $arq -Force; $baixou = $true }
            else { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue; Write-Host "##INFO O link nao e uma imagem. Use o link RAW do GitHub (o que abre so a imagem no navegador)." }
        } else { Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue }
    } else {
        Write-Host "##INFO Sem internet: vou usar a imagem que ja estiver na pasta Imagens, se existir."
    }

    if (-not $baixou) {
        if ((Test-Path -LiteralPath $arq) -and ((Get-Item -LiteralPath $arq).Length -gt 20000)) {
            Write-Host "##INFO Usando a imagem que ja esta em: $arq"
        } else {
            if (Test-Internet) { Set-Falha 24 "nao consegui baixar a imagem: $Url" } else { Set-Falha 2 "baixar a imagem do tema GTA 6" }
            return
        }
    } else {
        Write-Host "##INFO Imagem baixada e salva em: $arq"
    }

    try {
        $wpApi = 'using System; using System.Runtime.InteropServices; public class GtaWallpaperAPI { [DllImport("user32.dll", CharSet = CharSet.Auto)] public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni); }'
        Add-Type -TypeDefinition $wpApi -ErrorAction SilentlyContinue
        try {
            $reg = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey("Control Panel\Desktop", $true)
            $reg.SetValue("WallpaperStyle", "10")
            $reg.SetValue("TileWallpaper", "0")
            $reg.Close()
        } catch {}
        [void][GtaWallpaperAPI]::SystemParametersInfo(0x0014, 0, $arq, 0x01 -bor 0x02)
        Write-Host "##INFO Papel de parede aplicado na Area de Trabalho."
        $global:LASTEXITCODE = 0
    } catch {
        Set-Falha 24 ("nao consegui aplicar o papel de parede: " + ($_.Exception.Message -replace '\s+', ' '))
    }
}

function Invoke-SimulacaoTeste {
    # Modo teste: mostra o que seria feito, sem instalar nada
    param([string]$Cmd)
    $global:LASTEXITCODE = 0
    Write-Host "##INFO [TESTE] Nada sera instalado. Comando: $Cmd"
    if ($Cmd -match "^Install-AppFallback -Id '([^']+)'") {
        $id = $Matches[1]
        $tab = Get-ProgramTable
        $e = $null
        if ($tab.ContainsKey($id)) { $e = $tab[$id] }
        if (Test-AppDetectado -Id $id) { Write-Host "##INFO [TESTE] Ja instalado: seria ignorado (JA)."; return }
        if (Get-WingetExecutable) { Write-Host "##INFO [TESTE] WinGet pronto: tentaria o ID $id." }
        else { Write-Host "##INFO [TESTE] WinGet ausente: instalaria o WinGet primeiro (3 metodos)." }
        if ($e -and $e.Alt -and @($e.Alt).Count -gt 0) { Write-Host ("##INFO [TESTE] IDs alternativos: " + (@($e.Alt) -join ', ')) }
        if ($e -and $e.Url) { Write-Host ("##INFO [TESTE] Plano B (download direto): " + $e.Url) }
        elseif ($e -and $e.Especial) { Write-Host "##INFO [TESTE] Plano B: instalador direto especial." }
        else { Write-Host "##INFO [TESTE] Sem link direto na tabela (se o WinGet falhar: ERRO 14)." }
    }
}

function Download-FileSafe {
    # Tenta ate 3 vezes (com espera) antes de desistir: ajuda em falha passageira de rede
    param([string]$Uri, [string]$OutFile, [int]$TimeoutSec = 120, [int]$MinBytes = 500000, [int]$Tentativas = 3)
    for ($i = 1; $i -le $Tentativas; $i++) {
        if (Download-FileOnce -Uri $Uri -OutFile $OutFile -TimeoutSec $TimeoutSec -MinBytes $MinBytes) { return $true }
        if ($i -lt $Tentativas) {
            $espera = 4 * $i
            Write-Host "##INFO Download falhou (tentativa $i de $Tentativas). Nova tentativa em $espera s..."
            Start-Sleep -Seconds $espera
        }
    }
    return $false
}

function Set-FalhaDownload {
    param([string]$Detalhe = '')
    if (Test-Internet) { Set-Falha 8 $Detalhe } else { Set-Falha 2 $Detalhe }
}

function Download-FileOnce {
    param([string]$Uri, [string]$OutFile, [int]$TimeoutSec = 120, [int]$MinBytes = 500000)
    try {
        Invoke-WebRequest -Uri $Uri -OutFile $OutFile -UseBasicParsing -TimeoutSec $TimeoutSec -ErrorAction Stop
        if ((Test-Path $OutFile) -and (Get-Item $OutFile).Length -gt $MinBytes) { return $true }
    } catch {}
    try {
        $curl = Get-Command curl.exe -ErrorAction SilentlyContinue
        if ($curl) {
            $code = Invoke-ProcessWithTimeout -FilePath $curl.Source -ArgumentList "--fail --location --silent --connect-timeout 20 --max-time $TimeoutSec --output `"$OutFile`" `"$Uri`"" -TimeoutSeconds ($TimeoutSec + 15)
            if ($code -eq 0 -and (Test-Path $OutFile) -and (Get-Item $OutFile).Length -gt $MinBytes) { return $true }
        }
    } catch {}
    return $false
}

function Install-GamerPowerPlan {
    $rx = '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}'
    $ativado = $false
    try {
        # 1) ja existe um plano de desempenho maximo? usa ele (evita criar copias a cada execucao)
        try {
            foreach ($linha in @(powercfg /list 2>$null)) {
                if ($linha -match 'Ultimate|Desempenho M[aá]ximo|Desempenho Superior|Rendimiento (m[aá]ximo|superior)') {
                    $m = [regex]::Match([string]$linha, $rx)
                    if ($m.Success) { powercfg -setactive $m.Value 2>$null | Out-Null; if ($LASTEXITCODE -eq 0) { $ativado = $true; break } }
                }
            }
        } catch {}
        # 2) cria o plano oculto de Desempenho Maximo (Windows 10 1803+ e Windows 11)
        if (-not $ativado) {
            try {
                $s = (powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null | Out-String)
                $m = [regex]::Match($s, $rx)
                if ($m.Success) { powercfg -setactive $m.Value 2>$null | Out-Null; if ($LASTEXITCODE -eq 0) { $ativado = $true } }
            } catch {}
        }
        # 3) Alto Desempenho padrao
        if (-not $ativado) {
            try { powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null | Out-Null; if ($LASTEXITCODE -eq 0) { $ativado = $true } } catch {}
        }
        # 4) Alto Desempenho oculto (alguns notebooks): cria a partir do padrao
        if (-not $ativado) {
            try {
                $s = (powercfg -duplicatescheme 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null | Out-String)
                $m = [regex]::Match($s, $rx)
                if ($m.Success) { powercfg -setactive $m.Value 2>$null | Out-Null; if ($LASTEXITCODE -eq 0) { $ativado = $true } }
            } catch {}
        }
    } catch {}
    # Depois de trocar de plano, o plano novo vem com os tempos de suspensao padrao: aplica "nunca" de novo em todos
    Set-EnergiaNuncaSuspender
    $global:LASTEXITCODE = 0
}

function Get-DismPath {
    # PowerShell 32 bits em Windows 64 bits precisa do Sysnative para achar o DISM correto
    $sn = Join-Path $env:SystemRoot 'Sysnative\dism.exe'
    if (Test-Path -LiteralPath $sn) { return $sn }
    $p = Join-Path $env:SystemRoot 'System32\dism.exe'
    if (Test-Path -LiteralPath $p) { return $p }
    return 'dism.exe'
}

function Test-NetFx3Enabled {
    try {
        $v = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v3.5' -ErrorAction Stop
        if ($v.Install -eq 1) { return $true }
    } catch {}
    try {
        if (Get-Command Get-WindowsOptionalFeature -ErrorAction SilentlyContinue) {
            $f = Get-WindowsOptionalFeature -Online -FeatureName NetFx3 -ErrorAction Stop
            if ($f.State -eq 'Enabled') { return $true }
        }
    } catch {}
    try {
        $o = (& (Get-DismPath) /Online /Get-FeatureInfo /FeatureName:NetFx3 2>$null | Out-String)
        if ($o -match '(?i)(State|Estado)\s*:\s*(Enabled|Habilitad|Ativad)') { return $true }
    } catch {}
    return $false
}

function Install-GamerNetFx3 {
    # .NET Framework 3.5 e um recurso do Windows: sao 3 caminhos (Windows Update, midia local, contornando WSUS)
    if (Test-NetFx3Enabled) { Write-Host "##INFO .NET Framework 3.5 ja esta ativo."; $global:LASTEXITCODE = -1978335189; return }
    $okCodes = @(0, 3010)

    foreach ($svc in @('wuauserv', 'bits')) {
        try {
            $sv = Get-Service -Name $svc -ErrorAction Stop
            if ($sv.StartType -eq 'Disabled') { Set-Service -Name $svc -StartupType Manual -ErrorAction SilentlyContinue }
            if ($sv.Status -ne 'Running') { Start-Service -Name $svc -ErrorAction SilentlyContinue }
        } catch {}
    }

    Write-Host "##INFO Tentativa 1: ativando .NET 3.5 via DISM / Windows Update (limite 420s)..."
    $code = Invoke-ProcessWithTimeout -FilePath (Get-DismPath) -ArgumentList "/Online /Enable-Feature /FeatureName:NetFx3 /All /NoRestart /Quiet" -TimeoutSeconds 420
    if (($okCodes -contains $code) -or (Test-NetFx3Enabled)) { $global:LASTEXITCODE = 0; return }

    Write-Host "##INFO Tentativa 2: procurando midia do Windows (pasta sources\sxs) nas unidades..."
    $sxsList = @()
    foreach ($d in (Get-PSDrive -PSProvider FileSystem -ErrorAction SilentlyContinue)) {
        $cand = Join-Path $d.Root 'sources\sxs'
        if (Test-Path -LiteralPath $cand) { $sxsList += $cand }
    }
    foreach ($sxs in $sxsList) {
        Write-Host "##INFO Usando origem local: $sxs"
        $code = Invoke-ProcessWithTimeout -FilePath (Get-DismPath) -ArgumentList "/Online /Enable-Feature /FeatureName:NetFx3 /All /LimitAccess /Source:`"$sxs`" /NoRestart /Quiet" -TimeoutSeconds 300
        if (($okCodes -contains $code) -or (Test-NetFx3Enabled)) { $global:LASTEXITCODE = 0; return }
    }

    $auKey = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
    $oldWu = $null
    try { if (Test-Path $auKey) { $oldWu = (Get-ItemProperty -Path $auKey -Name UseWUServer -ErrorAction SilentlyContinue).UseWUServer } } catch {}
    if ($null -ne $oldWu) {
        Write-Host "##INFO Tentativa 3: WSUS detectado. Liberando o Windows Update temporariamente..."
        try {
            Set-ItemProperty -Path $auKey -Name UseWUServer -Value 0 -ErrorAction Stop
            Restart-Service -Name wuauserv -Force -ErrorAction SilentlyContinue
            $code = Invoke-ProcessWithTimeout -FilePath (Get-DismPath) -ArgumentList "/Online /Enable-Feature /FeatureName:NetFx3 /All /NoRestart /Quiet" -TimeoutSeconds 420
            if (($okCodes -contains $code) -or (Test-NetFx3Enabled)) { $global:LASTEXITCODE = 0; return }
        } finally {
            try { Set-ItemProperty -Path $auKey -Name UseWUServer -Value $oldWu -ErrorAction SilentlyContinue; Restart-Service -Name wuauserv -Force -ErrorAction SilentlyContinue } catch {}
        }
    }

    Write-Host "##INFO Nao foi possivel ativar o .NET 3.5. Dica: monte a ISO do Windows (ou plugue o pendrive de instalacao) e rode o Kit Gamer de novo."
    Set-Falha 15 '.NET Framework 3.5'
}

function Test-DotNetDesktop8Installed {
    try {
        $dir = Join-Path $env:ProgramFiles 'dotnet\shared\Microsoft.WindowsDesktop.App'
        if ((Test-Path -LiteralPath $dir) -and (Get-ChildItem -LiteralPath $dir -Directory -Filter '8.*' -ErrorAction SilentlyContinue)) { return $true }
    } catch {}
    return $false
}

function Test-DotNetDesktop10Installed {
    try {
        $dir = Join-Path $env:ProgramFiles 'dotnet\shared\Microsoft.WindowsDesktop.App'
        if ((Test-Path -LiteralPath $dir) -and (Get-ChildItem -LiteralPath $dir -Directory -Filter '10.*' -ErrorAction SilentlyContinue)) { return $true }
    } catch {}
    return $false
}

function Test-InstallerSignature {
    param([string]$Path)
    try {
        $sig = Get-AuthenticodeSignature -FilePath $Path -ErrorAction Stop
        if ($sig.Status -eq 'NotSigned' -or $sig.Status -eq 'HashMismatch') { return $false }
    } catch {}
    return $true
}

function Get-DotNetDesktopRuntimeUrls {
    param([string]$Channel = '8.0')
    $found = @()
    $metaUrls = @(
        "https://builds.dotnet.microsoft.com/dotnet/release-metadata/$Channel/releases.json",
        "https://dotnetcli.blob.core.windows.net/dotnet/release-metadata/$Channel/releases.json",
        "https://dotnetcli.azureedge.net/dotnet/release-metadata/$Channel/releases.json"
    )
    foreach ($m in $metaUrls) {
        try {
            $json = Invoke-RestMethod -Uri $m -UseBasicParsing -TimeoutSec 30 -ErrorAction Stop
            if ($json -is [string]) { $json = $json | ConvertFrom-Json }
            foreach ($rel in ($json.releases | Select-Object -First 4)) {
                $f = $rel.windowsdesktop.files | Where-Object { $_.rid -eq 'win-x64' -and $_.name -like '*.exe' } | Select-Object -First 1
                if ($f -and $f.url) { $found += $f.url }
            }
            if ($found.Count -gt 0) { break }
        } catch {}
    }
    return $found
}

function Install-GamerDotNet8 {
    if (Test-DotNetDesktop8Installed) { Write-Host "##INFO .NET Desktop Runtime 8 ja esta instalado."; $global:LASTEXITCODE = -1978335189; return }
    $okCodes = @(0, 3010, 1641, 1638)
    [void](Ensure-WinGetInstalled)
    Write-Host "##INFO Tentativa 1: .NET Desktop Runtime 8 via WinGet..."
    $code = Invoke-WingetSafe -Id "Microsoft.DotNet.DesktopRuntime.8" -TimeoutSeconds 240
    if ($code -eq 0 -or $code -eq -1978335189 -or (Test-DotNetDesktop8Installed)) { $global:LASTEXITCODE = 0; return }

    $wg = Get-WingetExecutable
    if ($wg) {
        Write-Host "##INFO Atualizando fontes do WinGet e tentando de novo..."
        $null = Invoke-WingetIsolado -FilePath $wg -ArgumentList "source update" -TimeoutSeconds 60
        $code = Invoke-WingetSafe -Id "Microsoft.DotNet.DesktopRuntime.8" -TimeoutSeconds 240
        if ($code -eq 0 -or $code -eq -1978335189 -or (Test-DotNetDesktop8Installed)) { $global:LASTEXITCODE = 0; return }
    }

    Write-Host "##INFO Tentativa 2: link oficial permanente da Microsoft (aka.ms)..."
    $urls = @("https://aka.ms/dotnet/8.0/windowsdesktop-runtime-win-x64.exe")
    $dynamicLoaded = $false
    $i = 0
    while ($i -lt $urls.Count) {
        $u = $urls[$i]; $i++
        $p = Join-Path $env:TEMP ("dotnet8_" + [guid]::NewGuid().ToString('N') + ".exe")
        try {
            if (Download-FileSafe -Uri $u -OutFile $p -TimeoutSec 240 -MinBytes 30000000) {
                if (-not (Test-InstallerSignature -Path $p)) {
                    Write-Host "##INFO Assinatura invalida no arquivo baixado. Ignorando este link."
                } else {
                    Write-Host "##INFO Instalando .NET Desktop Runtime 8..."
                    $exit = Invoke-ProcessWithTimeout -FilePath $p -ArgumentList "/install /quiet /norestart" -TimeoutSeconds 300
                    if (($okCodes -contains $exit) -or (Test-DotNetDesktop8Installed)) { $global:LASTEXITCODE = 0; return }
                }
            }
        } finally { Remove-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue }

        if ($i -ge $urls.Count -and -not $dynamicLoaded) {
            $dynamicLoaded = $true
            Write-Host "##INFO Tentativa 3: buscando a versao mais recente no catalogo oficial do .NET..."
            $urls += @(Get-DotNetDesktopRuntimeUrls -Channel '8.0')
        }
    }
    Write-Host "##INFO Nao foi possivel instalar o .NET Desktop Runtime 8 (verifique a internet e tente de novo)."
    Set-FalhaDownload '.NET Desktop Runtime 8'
}


function Install-GamerDotNet10 {
    if (Test-DotNetDesktop10Installed) { Write-Host "##INFO .NET Desktop Runtime 10 ja esta instalado."; $global:LASTEXITCODE = -1978335189; return }
    $okCodes = @(0, 3010, 1641, 1638)
    [void](Ensure-WinGetInstalled)
    Write-Host "##INFO Tentativa 1: .NET Desktop Runtime 10 via WinGet..."
    $code = Invoke-WingetSafe -Id "Microsoft.DotNet.DesktopRuntime.10" -TimeoutSeconds 240
    if ($code -eq 0 -or $code -eq -1978335189 -or (Test-DotNetDesktop10Installed)) { $global:LASTEXITCODE = 0; return }

    $wg = Get-WingetExecutable
    if ($wg) {
        Write-Host "##INFO Atualizando fontes do WinGet e tentando de novo..."
        $null = Invoke-WingetIsolado -FilePath $wg -ArgumentList "source update" -TimeoutSeconds 60
        $code = Invoke-WingetSafe -Id "Microsoft.DotNet.DesktopRuntime.10" -TimeoutSeconds 240
        if ($code -eq 0 -or $code -eq -1978335189 -or (Test-DotNetDesktop10Installed)) { $global:LASTEXITCODE = 0; return }
    }

    Write-Host "##INFO Tentativa 2: link oficial permanente da Microsoft (aka.ms)..."
    $urls = @("https://aka.ms/dotnet/10.0/windowsdesktop-runtime-win-x64.exe")
    $dynamicLoaded = $false
    $i = 0
    while ($i -lt $urls.Count) {
        $u = $urls[$i]; $i++
        $p = Join-Path $env:TEMP ("dotnet10_" + [guid]::NewGuid().ToString('N') + ".exe")
        try {
            if (Download-FileSafe -Uri $u -OutFile $p -TimeoutSec 240 -MinBytes 30000000) {
                if (-not (Test-InstallerSignature -Path $p)) {
                    Write-Host "##INFO Assinatura invalida no arquivo baixado. Ignorando este link."
                } else {
                    Write-Host "##INFO Instalando .NET Desktop Runtime 10..."
                    $exit = Invoke-ProcessWithTimeout -FilePath $p -ArgumentList "/install /quiet /norestart" -TimeoutSeconds 300
                    if (($okCodes -contains $exit) -or (Test-DotNetDesktop10Installed)) { $global:LASTEXITCODE = 0; return }
                }
            }
        } finally { Remove-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue }

        if ($i -ge $urls.Count -and -not $dynamicLoaded) {
            $dynamicLoaded = $true
            Write-Host "##INFO Tentativa 3: buscando a versao mais recente no catalogo oficial do .NET..."
            $urls += @(Get-DotNetDesktopRuntimeUrls -Channel '10.0')
        }
    }
    Write-Host "##INFO Nao foi possivel instalar o .NET Desktop Runtime 10 (verifique a internet e tente de novo)."
    Set-FalhaDownload '.NET Desktop Runtime 10'
}


function Install-GamerXboxApp {
    # App Xbox (Game Pass / jogos da Microsoft Store). Nao esta no catalogo normal do WinGet: usa a fonte da Microsoft Store.
    $nome = 'App Xbox'
    try {
        if (Get-AppxPackage -AllUsers -Name 'Microsoft.GamingApp' -ErrorAction SilentlyContinue) {
            Write-Host "##INFO $nome ja esta instalado."
            $global:LASTEXITCODE = -1978335189; return
        }
    } catch {}
    if (-not (Test-Internet)) { Write-Host "##INFO Sem internet para instalar $nome."; Set-Falha 2 "$nome"; return }
    [void](Ensure-WinGetInstalled)
    $wg = Get-WingetExecutable
    if ($wg) {
        Write-Host "##INFO Instalando o $nome pela Microsoft Store (WinGet)..."
        $exit = Invoke-WingetIsolado -FilePath $wg -ArgumentList "install --id 9MV0B5HZVK9Z --source msstore --silent --accept-package-agreements --accept-source-agreements --disable-interactivity" -TimeoutSeconds 300
        $ok = ($exit -eq 0 -or $exit -eq -1978335189)
        try { if (Get-AppxPackage -AllUsers -Name 'Microsoft.GamingApp' -ErrorAction SilentlyContinue) { $ok = $true } } catch {}
        if ($ok) { $global:LASTEXITCODE = 0; return }
    }
    Write-Host "##INFO Abrindo a Microsoft Store para instalar o $nome manualmente..."
    try { Start-Process 'ms-windows-store://pdp/?productid=9MV0B5HZVK9Z' -ErrorAction SilentlyContinue } catch {}
    Set-Falha 6 "$nome (instale pela Microsoft Store que foi aberta)"
}

function Install-GamerVCRedist {
    [void](Ensure-WinGetInstalled)
    Write-Host "##INFO Tentativa 1: Instalando Visual C++ 2015-2022 (x64/x86) via WinGet..."
    $c64 = Invoke-WingetSafe -Id "Microsoft.VCRedist.2015+.x64" -TimeoutSeconds 150
    $c86 = Invoke-WingetSafe -Id "Microsoft.VCRedist.2015+.x86" -TimeoutSeconds 150
    if (($c64 -eq 0 -or $c64 -eq -1978335189) -and ($c86 -eq 0 -or $c86 -eq -1978335189)) {
        Write-Host "##INFO Visual C++ instalado via WinGet!"
        $global:LASTEXITCODE = 0; return
    }

    Write-Host "##INFO Tentativa 2: Baixando Visual C++ AIO (limite 240s)..."
    $aioUrls = @(
        "https://github.com/abbodi1406/vcredist/releases/latest/download/VisualCppRedist_AIO_x86_x64.exe",
        "https://github.com/ChrisTitusTech/winutil/raw/main/vcredist.exe"
    )
    foreach ($u in $aioUrls) {
        $p = Join-Path $env:TEMP ("vcredist_aio_" + [guid]::NewGuid().ToString('N') + ".exe")
        try {
            if (Download-FileSafe -Uri $u -OutFile $p -TimeoutSec 120) {
                $exit = Invoke-ProcessWithTimeout -FilePath $p -ArgumentList "/ai /gm2" -TimeoutSeconds 240
                if ($exit -eq 0 -or $exit -eq 3010) { $global:LASTEXITCODE = 0; return }
            }
        } finally { Remove-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue }
    }

    Write-Host "##INFO Tentativa 3: Forcando instalacao direta oficial Microsoft (x64 e x86)..."
    $msOk = $false
    foreach ($arch in @("x64", "x86")) {
        $msUrl = "https://aka.ms/vs/17/release/vc_redist.$arch.exe"
        $msFile = Join-Path $env:TEMP ("vc_ms_${arch}_" + [guid]::NewGuid().ToString('N') + ".exe")
        try {
            if (Download-FileSafe -Uri $msUrl -OutFile $msFile -TimeoutSec 90) {
                $exit = Invoke-ProcessWithTimeout -FilePath $msFile -ArgumentList "/install /quiet /norestart" -TimeoutSeconds 120
                if ($exit -eq 0 -or $exit -eq 3010 -or $exit -eq 1638) { $msOk = $true }
            }
        } finally { Remove-Item -LiteralPath $msFile -Force -ErrorAction SilentlyContinue }
    }
    if ($msOk) { $global:LASTEXITCODE = 0 } else { Set-FalhaDownload 'Visual C++ Redistributable' }
}

function Install-GamerDirectX {
    [void](Ensure-WinGetInstalled)
    Write-Host "##INFO Tentativa 1: Instalando DirectX via WinGet..."
    $wgCode = Invoke-WingetSafe -Id "Microsoft.DirectX" -TimeoutSeconds 180
    if ($wgCode -eq 0 -or $wgCode -eq -1978335189) { $global:LASTEXITCODE = $wgCode; return }

    Write-Host "##INFO Tentativa 2: Baixando DirectX Web Installer oficial..."
    $webFile = Join-Path $env:TEMP ("dxweb_" + [guid]::NewGuid().ToString('N') + ".exe")
    try {
        if (Download-FileSafe -Uri "https://download.microsoft.com/download/1/7/1/1718CCC4-6315-4D8E-9543-8E28A4E18C4C/dxwebsetup.exe" -OutFile $webFile -TimeoutSec 90 -MinBytes 100000) {
            $webCode = Invoke-ProcessWithTimeout -FilePath $webFile -ArgumentList "/Q" -TimeoutSeconds 180
            if ($webCode -eq 0 -or $webCode -eq 3010) { $global:LASTEXITCODE = 0; return }
        }
    } finally { Remove-Item -LiteralPath $webFile -Force -ErrorAction SilentlyContinue }

    Write-Host "##INFO Tentativa 3: Baixando pacote offline DirectX Jun 2010..."
    $dxUrls = @(
        "https://github.com/lucasg/Dependencies/releases/download/v1.11.1/directx_Jun2010_redist.exe",
        "https://archive.org/download/directx_Jun2010_redist/directx_Jun2010_redist.exe"
    )
    foreach ($u in $dxUrls) {
        $id = [guid]::NewGuid().ToString('N')
        $d = Join-Path $env:TEMP "dxsetup_$id.exe"
        $dir = Join-Path $env:TEMP "DX_$id"
        try {
            if (Download-FileSafe -Uri $u -OutFile $d -TimeoutSec 120 -MinBytes 5000000) {
                New-Item -ItemType Directory -Force -Path $dir | Out-Null
                $null = Invoke-ProcessWithTimeout -FilePath $d -ArgumentList "/Q /T:`"$dir`"" -TimeoutSeconds 90
                $setupExe = Join-Path $dir "DXSETUP.exe"
                if (Test-Path $setupExe) {
                    $insCode = Invoke-ProcessWithTimeout -FilePath $setupExe -ArgumentList "/silent" -TimeoutSeconds 180
                    if ($insCode -eq 0 -or $insCode -eq 3010) { $global:LASTEXITCODE = 0; return }
                }
            }
        } finally {
            Remove-Item -LiteralPath $d -Force -ErrorAction SilentlyContinue
            Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
    Set-FalhaDownload 'DirectX'
}

function Install-GamerGPUApp {
    [void](Ensure-WinGetInstalled)
    Write-Host "##INFO Detectando Hardware de Video (Intel/AMD/NVIDIA)..."
    try {
        $gpus = Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue
        if (-not $gpus) { Write-Host "##INFO Nenhuma placa de video detectada."; $global:LASTEXITCODE = 0; return }
        $gpuNames = $gpus | Select-Object -ExpandProperty Name
        Write-Host "##INFO GPU(s) Detectada(s): $($gpuNames -join ' | ')"

        foreach ($gpu in $gpus) {
            $name = $gpu.Name
            $appId = $null; $appName = $null; $directUrl = $null; $webUrl = $null
            if ($name -match '(?i)NVIDIA') {
                $appId = 'Nvidia.NVIDIAApp'; $appName = 'NVIDIA App (Oficial)'; $directUrl = 'https://dtm.nvidia.com/nvidia-app/direct-download'; $webUrl = 'https://www.nvidia.com/pt-br/software/nvidia-app/'
            } elseif ($name -match '(?i)AMD|Radeon') {
                $appId = 'AdvancedMicroDevices.AMDSoftware'; $appName = 'AMD Software Adrenalin'; $webUrl = 'https://www.amd.com/pt/support/download/drivers.html'
            } elseif ($name -match '(?i)Intel') {
                $appId = 'Intel.DriverAndSupportAssistant'; $appName = 'Intel Driver & Support Assistant'; $directUrl = 'https://dsadata.intel.com/installer'; $webUrl = 'https://www.intel.com.br/content/www/br/pt/support/intel-driver-support-assistant.html'
            }

            if ($appId) {
                $success = $false
                Write-Host "##INFO Processando $appName..."
                $wgCode = Invoke-WingetSafe -Id $appId -TimeoutSeconds 240
                if ($wgCode -eq 0 -or $wgCode -eq -1978335189) { $success = $true }
                if (-not $success -and $directUrl) {
                    $setupPath = Join-Path $env:TEMP ("gpu_setup_" + [guid]::NewGuid().ToString('N') + ".exe")
                    try {
                        if (Download-FileSafe -Uri $directUrl -OutFile $setupPath -TimeoutSec 150) {
                            $exit = Invoke-ProcessWithTimeout -FilePath $setupPath -ArgumentList "/s /noreboot" -TimeoutSeconds 240
                            if ($exit -eq 0 -or $exit -eq 3010) { $success = $true }
                        }
                    } finally { Remove-Item -LiteralPath $setupPath -Force -ErrorAction SilentlyContinue }
                }
                if (-not $success -and $webUrl) {
                    Write-Host "##INFO Abrindo pagina oficial no navegador..."
                    Start-Process $webUrl -ErrorAction SilentlyContinue
                }
            }
        }
        $global:LASTEXITCODE = 0
    } catch { $global:LASTEXITCODE = 0 }
}

function Invoke-WindowsUpdate {
    Write-Host "##INFO Iniciando varredura de atualizacoes do Windows (aguarde)..."
    try {
        $session = New-Object -ComObject Microsoft.Update.Session
        $searcher = $session.CreateUpdateSearcher()
        $result = $searcher.Search("IsInstalled=0 and Type='Software'")
        if ($result.Updates.Count -eq 0) { Write-Host "##INFO Nenhuma atualizacao pendente"; $global:LASTEXITCODE = 0; return }
        Write-Host ("##INFO Encontradas " + $result.Updates.Count + " atualizacoes. Baixando...")
        $downloader = $session.CreateUpdateDownloader(); $downloader.Updates = $result.Updates; $downloader.Download() | Out-Null
        Write-Host "##INFO Baixado. Instalando agora (pode demorar)..."
        $installer = $session.CreateUpdateInstaller(); $installer.Updates = $result.Updates; $installResult = $installer.Install()
        $global:LASTEXITCODE = if ($installResult.ResultCode -eq 2) { 0 } else { $installResult.ResultCode }
    } catch { Write-Host ("##INFO Erro interno: " + $_.Exception.Message); Set-Falha 19 ("Windows Update: " + ($_.Exception.Message -replace '\s+', ' ')) }
}

function Invoke-DriverUpdate {
    Write-Host "##INFO Buscando drivers oficiais pelo Windows Update..."
    try {
        $session = New-Object -ComObject Microsoft.Update.Session
        $searcher = $session.CreateUpdateSearcher()
        $result = $searcher.Search("IsInstalled=0 and Type='Driver'")
        if ($result.Updates.Count -eq 0) { Write-Host "##INFO Todos os drivers ja estao atualizados"; $global:LASTEXITCODE = 0; return }
        Write-Host ("##INFO Encontrados " + $result.Updates.Count + " drivers pendentes. Baixando...")
        $downloader = $session.CreateUpdateDownloader(); $downloader.Updates = $result.Updates; $downloader.Download() | Out-Null
        Write-Host "##INFO Instalando drivers na maquina..."
        $installer = $session.CreateUpdateInstaller(); $installer.Updates = $result.Updates; $installResult = $installer.Install()
        $global:LASTEXITCODE = if ($installResult.ResultCode -eq 2) { 0 } else { $installResult.ResultCode }
    } catch { Write-Host ("##INFO Erro ao buscar drivers: " + $_.Exception.Message); Set-Falha 19 ("Drivers: " + ($_.Exception.Message -replace '\s+', ' ')) }
}

function Get-VerifiedInstaller {
    param([string]$Uri, [string]$FileName, [string]$PublisherPattern)
    $path = Join-Path $env:TEMP $FileName
    Invoke-WebRequest -Uri $Uri -OutFile $path -UseBasicParsing -TimeoutSec 180 -ErrorAction Stop
    $signature = Get-AuthenticodeSignature -FilePath $path
    if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch $PublisherPattern) {
        Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
        throw "Assinatura digital invalida: $Uri"
    }
    return $path
}

function Test-SumatraInstalled {
    $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:LOCALAPPDATA) | Where-Object { $_ }
    foreach ($root in $roots) {
        if (Test-Path -LiteralPath (Join-Path $root 'SumatraPDF\SumatraPDF.exe')) { return $true }
    }
    return $false
}

function Test-AdobeReaderInstalled {
    $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) | Where-Object { $_ }
    foreach ($root in $roots) {
        foreach ($relative in @('Adobe\Acrobat DC\Acrobat\Acrobat.exe','Adobe\Acrobat Reader DC\Reader\AcroRd32.exe')) {
            if (Test-Path -LiteralPath (Join-Path $root $relative)) { return $true }
        }
    }
    return $false
}

function Install-AdobeReaderDirect {
    $global:LASTEXITCODE = 1
    if (Test-AdobeReaderInstalled) { $global:LASTEXITCODE = -1978335189; return }
    if (-not (Test-Os64)) { return }
    $url = 'https://ardownload2.adobe.com/pub/adobe/acrobat/win/AcrobatDC/2600322075/AcroRdrDCx642600322075_MUI.exe'
    $setup = Join-Path $env:TEMP ('AdobeReader_' + [guid]::NewGuid().ToString('N') + '.exe')
    try {
        if (Download-FileSafe -Uri $url -OutFile $setup -TimeoutSec 240) {
            $sig = Get-AuthenticodeSignature -FilePath $setup
            if ($sig.Status -eq 'Valid' -and $sig.SignerCertificate.Subject -match '(?i)(CN|O)=Adobe') {
                $code = Invoke-ProcessWithTimeout -FilePath $setup -ArgumentList '-sfx_nu /sAll /rs /msi EULA_ACCEPT=YES' -TimeoutSeconds 240
                if (@(0,3010,1641) -contains $code) { $global:LASTEXITCODE = 0 }
                elseif ($code -eq 1638 -and (Test-AdobeReaderInstalled)) { $global:LASTEXITCODE = -1978335189 }
            }
        }
    } finally { Remove-Item -LiteralPath $setup -Force -ErrorAction SilentlyContinue }
}

function Test-MenuPackageInstalled {
    param([string]$Id)
    $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) | Where-Object { $_ }
    $relative = if ($Id -eq 'RARLab.WinRAR') { 'WinRAR\WinRAR.exe' } else { 'MSI Afterburner\MSIAfterburner.exe' }
    foreach ($root in $roots) { if (Test-Path -LiteralPath (Join-Path $root $relative)) { return $true } }
    return $false
}

function Install-MenuPackageDirect {
    param([string]$Id)
    $global:LASTEXITCODE = 1
    if (Test-MenuPackageInstalled -Id $Id) { $global:LASTEXITCODE = -1978335189; return }
    if ($Id -eq 'RARLab.WinRAR') {
        $url = 'https://www.rarlab.com/rar/winrar-x64-723br.exe'
        $dl = Join-Path $env:TEMP ('WinRAR_' + [guid]::NewGuid().ToString('N') + '.exe')
        try {
            if (Download-FileSafe -Uri $url -OutFile $dl -TimeoutSec 180) {
                $code = Invoke-ProcessWithTimeout -FilePath $dl -ArgumentList '-s1' -TimeoutSeconds 180
                if (@(0,3010,1641) -contains $code -and (Test-MenuPackageInstalled -Id $Id)) { $global:LASTEXITCODE = 0 }
            }
        } finally { Remove-Item -LiteralPath $dl -Force -ErrorAction SilentlyContinue }
    } else {
        $url = 'https://ftp.nluug.nl/pub/games/PC/guru3d/afterburner/%5BGuru3D%5D-MSIAfterburnerSetup466Build16757.zip'
        $dl = Join-Path $env:TEMP ('AB_' + [guid]::NewGuid().ToString('N') + '.zip')
        $dir = Join-Path $env:TEMP ('AB_' + [guid]::NewGuid().ToString('N'))
        try {
            if (Download-FileSafe -Uri $url -OutFile $dl -TimeoutSec 180) {
                Expand-Archive -LiteralPath $dl -DestinationPath $dir -Force
                $exe = Get-ChildItem -Path $dir -Filter "MSIAfterburnerSetup*.exe" | Select-Object -First 1
                if ($exe) {
                    $code = Invoke-ProcessWithTimeout -FilePath $exe.FullName -ArgumentList '/S' -TimeoutSeconds 180
                    if (@(0,3010,1641) -contains $code -and (Test-MenuPackageInstalled -Id $Id)) { $global:LASTEXITCODE = 0 }
                }
            }
        } finally {
            Remove-Item -LiteralPath $dl -Force -ErrorAction SilentlyContinue
            Remove-Item -LiteralPath $dir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

function Get-ProgramTable {
    # Tabela de programas (IDs do WinGet, IDs alternativos, nome para busca e link direto) fica aqui no codigo
    if ($global:ProgTable) { return $global:ProgTable }
    $global:ProgTable = Get-ProgramTableDefault
    return $global:ProgTable
}

function Test-AppDetectado {
    param([string]$Id)
    $tab = Get-ProgramTable
    if (-not $tab.ContainsKey($Id)) { return $false }
    $e = $tab[$Id]
    if (-not $e.Detect) { return $false }
    $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:ProgramW6432, $env:LOCALAPPDATA) | Where-Object { $_ } | Select-Object -Unique
    foreach ($root in $roots) {
        foreach ($rel in @($e.Detect)) {
            if (Test-Path -LiteralPath (Join-Path $root $rel)) { return $true }
        }
    }
    return $false
}

function Complete-AppOk {
    param([string]$Id, [int]$Code = 0)
    if ($Id -eq 'Google.Chrome') { try { Set-TaskbarChromeLayout } catch {} }
    if ($Code -eq -1978335189 -or $Code -eq -1978335135) { $global:LASTEXITCODE = -1978335189 }
    else { $global:LASTEXITCODE = 0 }
}

function Install-AppFallback {
    # Ordem: (0) ja instalado? -> (1) WinGet com o ID -> (2) IDs alternativos e busca por nome (tabela)
    #        -> (3) instalador direto da tabela -> (4) abre a pagina oficial e devolve o codigo de erro
    param([string]$Id)
    $global:LASTEXITCODE = 1
    if ($Id -eq 'Xbox.App') { Install-GamerXboxApp; return }
    $global:ErrCode = 0
    $global:ErrDet = ''
    try {
        $tab = Get-ProgramTable
        $e = $null
        if ($tab.ContainsKey($Id)) { $e = $tab[$Id] }
        $nome = $Id
        if ($e -and $e.Nome) { $nome = $e.Nome }

        if (Test-AppDetectado -Id $Id) {
            Write-Host "##INFO $nome ja esta instalado."
            $global:LASTEXITCODE = -1978335189
            return
        }
        if (-not (Test-Internet)) {
            Write-Host "##INFO Sem internet para instalar $nome."
            Set-Falha 2 "$nome"
            return
        }

        $ultimoErro = 6
        $semFonte = $true
        if ($e -and ($e.Url -or $e.Especial)) { $semFonte = $false }

        # (1) e (2) WinGet
        [void](Ensure-WinGetInstalled)
        if ($global:WingetPronto) {
            $ids = @($Id)
            if ($e -and $e.Alt) { $ids += @($e.Alt) }
            foreach ($tryId in $ids) {
                $code = Invoke-WingetSafe -Id $tryId -TimeoutSeconds 240
                if ($code -eq 0 -or $code -eq -1978335189 -or $code -eq -1978335135 -or (Test-AppDetectado -Id $Id)) {
                    Complete-AppOk -Id $Id -Code $code
                    return
                }
                $ultimoErro = Convert-RawToErr $code
                if ($ultimoErro -eq 19) { $ultimoErro = 6 }
                Write-Host "##INFO WinGet ($tryId) falhou: codigo $code (ERRO $ultimoErro)."
                if ($code -eq 1460) { break }
            }
            if ($ultimoErro -eq 5 -and $e -and $e.Busca) {
                Write-Host "##INFO ID nao encontrado. Procurando pelo nome na tabela: $($e.Busca)..."
                $code = Invoke-WingetSafe -Id $e.Busca -TimeoutSeconds 240 -PorNome
                if ($code -eq 0 -or $code -eq -1978335189 -or $code -eq -1978335135 -or (Test-AppDetectado -Id $Id)) {
                    Complete-AppOk -Id $Id -Code $code
                    return
                }
                $c2 = Convert-RawToErr $code
                if ($c2 -ne 19) { $ultimoErro = $c2 }
            }
        } else {
            $ultimoErro = 3
        }

        # (3a) instaladores especiais ja existentes neste programa
        if ($e -and $e.Especial) {
            Write-Host "##INFO Tentando instalacao direta de $nome..."
            if ($e.Especial -eq 'MenuPackage') { Install-MenuPackageDirect -Id $Id }
            elseif ($e.Especial -eq 'Adobe') { Install-AdobeReaderDirect }
            $r = $global:LASTEXITCODE
            if ($r -eq 0 -or $r -eq -1978335189) { Complete-AppOk -Id $Id -Code $r; return }
            $ultimoErro = 8
        }

        # (3b) download direto pela tabela
        if ($e -and $e.Url) {
            Write-Host "##INFO Tentando download direto de $nome (tabela de programas)..."
            $ext = '.exe'
            if ($e.Tipo -eq 'msi') { $ext = '.msi' }
            $dl = Join-Path $env:TEMP ('app_' + [guid]::NewGuid().ToString('N') + $ext)
            try {
                if (-not (Download-FileSafe -Uri $e.Url -OutFile $dl -TimeoutSec 240 -MinBytes 300000)) {
                    $ultimoErro = 8
                    Write-Host "##INFO Download direto de $nome falhou (ERRO 8)."
                } else {
                    $assinaturaOk = $true
                    if ($e.Assinatura) {
                        $sig = Get-AuthenticodeSignature -FilePath $dl
                        if ($sig.Status -ne 'Valid' -or -not $sig.SignerCertificate -or $sig.SignerCertificate.Subject -notmatch $e.Assinatura) {
                            $assinaturaOk = $false
                            $ultimoErro = 9
                            Write-Host "##INFO Assinatura digital de $nome nao confere (ERRO 9)."
                        }
                    }
                    if ($assinaturaOk) {
                        if ($e.Tipo -eq 'msi') {
                            $code = Invoke-ProcessWithTimeout -FilePath (Join-Path $env:SystemRoot 'System32\msiexec.exe') -ArgumentList ("/i `"$dl`" " + $e.Args) -TimeoutSeconds 300
                        } else {
                            $code = Invoke-ProcessWithTimeout -FilePath $dl -ArgumentList $e.Args -TimeoutSeconds 300
                        }
                        if (@(0, 3010, 1641) -contains $code) {
                            if ((-not $e.Detect) -or (Test-AppDetectado -Id $Id)) { Complete-AppOk -Id $Id -Code 0; return }
                            $ultimoErro = 10
                        } else {
                            $ultimoErro = Convert-RawToErr $code
                            if ($ultimoErro -eq 19) { $ultimoErro = 21 }
                            Write-Host "##INFO Instalador de $nome terminou com codigo $code (ERRO $ultimoErro)."
                        }
                    }
                }
            } finally {
                Remove-Item -LiteralPath $dl -Force -ErrorAction SilentlyContinue
            }
        }

        # (4) nada funcionou
        if ($e -and $e.Pagina -and $ultimoErro -ne 2) {
            Write-Host "##INFO Abrindo a pagina oficial de $nome para instalar manualmente..."
            try { Start-Process $e.Pagina -ErrorAction SilentlyContinue } catch {}
        }
        $det = $nome
        if ($semFonte) { $det = "$nome (sem link direto na tabela de programas - ERRO 14)" }
        Set-Falha $ultimoErro $det
    } catch {
        Set-Falha 19 ("excecao: " + ($_.Exception.Message -replace '\s+', ' '))
    }
}

function Get-OfficeInstaller {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    Set-SafeTls
    $uri = 'https://raw.githubusercontent.com/Elsonsou124/etveel/main/OFF.bat'
    $response = Invoke-WebRequest -Uri $uri -UseBasicParsing -TimeoutSec 180 -ErrorAction Stop
    $txt = [string]$response.Content
    $marker = '###' + 'PAYLOAD###'
    $index = $txt.LastIndexOf($marker)
    if ($index -lt 0) { throw 'Payload do Office nao encontrada.' }
    $payload = $txt.Substring($index + $marker.Length) -replace '\s', ''
    $bytes = [Convert]::FromBase64String($payload)
    if ($bytes.Length -lt 2 -or $bytes[0] -ne 77 -or $bytes[1] -ne 90) { throw 'Executavel invalido' }
    $exe = Join-Path $env:TEMP ('OfficeSetup_' + [guid]::NewGuid().ToString('N') + '.exe')
    try {
        [IO.File]::WriteAllBytes($exe, $bytes)
        $signature = Get-AuthenticodeSignature -FilePath $exe
        if ($signature.Status -ne 'Valid' -or -not $signature.SignerCertificate -or $signature.SignerCertificate.Subject -notmatch '(?i)(CN|O)=Microsoft Corporation(?:,|$)') {
            throw 'Assinatura Microsoft invalida'
        }
        return $exe
    } catch {
        Remove-Item -LiteralPath $exe -Force -ErrorAction SilentlyContinue
        throw
    }
}

function Copy-FileMulti {
    # Copia um arquivo tentando varios metodos, do mais simples ao mais "teimoso". Nunca lanca erro.
    param([string]$Src, [string]$DstDir)
    $name = [IO.Path]::GetFileName($Src)
    $dst = Join-Path $DstDir $name
    try { if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Force -ErrorAction SilentlyContinue } } catch {}
    $metodos = @(
        @{ N = 'Copy-Item'; S = { Copy-Item -LiteralPath $Src -Destination $dst -Force -ErrorAction Stop } },
        @{ N = '.NET File.Copy'; S = { [IO.File]::Copy($Src, $dst, $true) } },
        @{ N = 'cmd copy'; S = { [void](Invoke-ProcessWithTimeout -FilePath (Join-Path $env:SystemRoot 'System32\cmd.exe') -ArgumentList ('/c copy /y "' + $Src + '" "' + $dst + '"') -TimeoutSeconds 30) } },
        @{ N = 'robocopy'; S = { [void](Invoke-ProcessWithTimeout -FilePath (Join-Path $env:SystemRoot 'System32\robocopy.exe') -ArgumentList ('"' + (Split-Path -Parent $Src) + '" "' + $DstDir + '" "' + $name + '" /R:1 /W:1 /NJH /NJS /NP /NFL /NDL') -TimeoutSeconds 30) } },
        @{ N = 'leitura em bytes'; S = {
            $fi = [IO.File]::Open($Src, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite)
            try {
                $fo = [IO.File]::Open($dst, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::Read)
                try {
                    $buf = New-Object byte[] 65536
                    while (($n = $fi.Read($buf, 0, $buf.Length)) -gt 0) { $fo.Write($buf, 0, $n) }
                } finally { $fo.Dispose() }
            } finally { $fi.Dispose() }
        } },
        @{ N = 'Shell.Application'; S = {
            $sh = New-Object -ComObject Shell.Application
            $sh.NameSpace($DstDir).CopyHere($Src, 0x614)
            for ($i = 0; $i -lt 12; $i++) { if (Test-Path -LiteralPath $dst) { break }; Start-Sleep -Milliseconds 300 }
        } },
        @{ N = 'recriar atalho'; S = {
            $ws = New-Object -ComObject WScript.Shell
            $o = $ws.CreateShortcut($Src)
            if (-not $o.TargetPath) { throw 'atalho sem destino' }
            $nw = $ws.CreateShortcut($dst)
            $nw.TargetPath = $o.TargetPath
            $nw.Arguments = $o.Arguments
            $nw.WorkingDirectory = $o.WorkingDirectory
            $nw.IconLocation = $o.IconLocation
            $nw.Description = $o.Description
            $nw.Save()
        } }
    )
    foreach ($x in $metodos) {
        try { & $x.S | Out-Null } catch {}
        if (Test-Path -LiteralPath $dst) { return $x.N }
    }
    return $null
}

function Copy-OfficeShortcuts {
    # Copia os atalhos do Office (Menu Iniciar) para a pasta "Office 365" na Area de Trabalho.
    param([int]$Tentativas = 1)
    $global:LASTEXITCODE = 1
    try {
        $cands = @()
        try { $cands += [Environment]::GetFolderPath('Desktop') } catch {}
        if ($env:USERPROFILE) { $cands += (Join-Path $env:USERPROFILE 'Desktop'); $cands += (Join-Path $env:USERPROFILE 'OneDrive\Desktop') }
        if ($env:PUBLIC) { $cands += (Join-Path $env:PUBLIC 'Desktop') }
        $desktopBase = $null
        foreach ($c in $cands) { if ($c -and (Test-Path -LiteralPath $c)) { $desktopBase = $c; break } }
        if (-not $desktopBase) { Write-Host "##INFO Area de Trabalho nao encontrada."; return }

        $desk = Join-Path $desktopBase 'Office 365'
        if (-not (Test-Path -LiteralPath $desk)) {
            try { New-Item -ItemType Directory -Force -Path $desk -ErrorAction Stop | Out-Null }
            catch {
                try { [void][IO.Directory]::CreateDirectory($desk) }
                catch { [void](Invoke-ProcessWithTimeout -FilePath (Join-Path $env:SystemRoot 'System32\cmd.exe') -ArgumentList ('/c mkdir "' + $desk + '"') -TimeoutSeconds 15) }
            }
        }
        if (-not (Test-Path -LiteralPath $desk)) { Write-Host "##INFO Nao foi possivel criar a pasta Office 365 na Area de Trabalho."; return }

        $apps = @(
            @{ N = 'Word';       P = '*Word*.lnk';       E = 'WINWORD.EXE' },
            @{ N = 'Excel';      P = '*Excel*.lnk';      E = 'EXCEL.EXE' },
            @{ N = 'PowerPoint'; P = '*PowerPoint*.lnk'; E = 'POWERPNT.EXE' },
            @{ N = 'Access';     P = '*Access*.lnk';     E = 'MSACCESS.EXE' },
            @{ N = 'Publisher';  P = '*Publisher*.lnk';  E = 'MSPUB.EXE' },
            @{ N = 'OneNote';    P = '*OneNote*.lnk';    E = 'ONENOTE.EXE' }
        )
        $excluir = '(?i)Wordpad|Voice|Accessib|Acessib|Ease'

        $pastas = @()
        foreach ($p in @("$env:ProgramData\Microsoft\Windows\Start Menu\Programs", "$env:APPDATA\Microsoft\Windows\Start Menu\Programs")) {
            if ($p -and (Test-Path -LiteralPath $p) -and ($pastas -notcontains $p)) { $pastas += $p }
        }
        try {
            foreach ($u in (Get-ChildItem -LiteralPath (Join-Path $env:SystemDrive 'Users') -Directory -ErrorAction SilentlyContinue)) {
                $sm = Join-Path $u.FullName 'AppData\Roaming\Microsoft\Windows\Start Menu\Programs'
                if ((Test-Path -LiteralPath $sm) -and ($pastas -notcontains $sm)) { $pastas += $sm }
            }
        } catch {}

        $copiados = 0
        $feitos = @{}
        for ($t = 1; $t -le $Tentativas; $t++) {
            foreach ($app in $apps) {
                if ($feitos.ContainsKey($app.N)) { continue }
                $achados = @()
                foreach ($dir in $pastas) {
                    $r = @()
                    try { $r = @(Get-ChildItem -LiteralPath $dir -Filter $app.P -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -notmatch $excluir } | ForEach-Object { $_.FullName }) } catch {}
                    if ($r.Count -eq 0) {
                        try { $r = @([IO.Directory]::GetFiles($dir, $app.P, [IO.SearchOption]::AllDirectories) | Where-Object { ([IO.Path]::GetFileName($_)) -notmatch $excluir }) } catch {}
                    }
                    foreach ($f in $r) { if ($achados -notcontains $f) { $achados += $f } }
                }
                $vistos = @{}
                foreach ($f in $achados) {
                    $nomeArq = [IO.Path]::GetFileName($f)
                    if ($vistos.ContainsKey($nomeArq)) { continue }
                    $vistos[$nomeArq] = 1
                    $met = Copy-FileMulti -Src $f -DstDir $desk
                    if ($met) { $copiados++; $feitos[$app.N] = 1; Write-Host "##INFO Atalho copiado ($met): $nomeArq" }
                    else { Write-Host "##INFO Nao foi possivel copiar: $nomeArq" }
                }
            }
            if ($feitos.Count -gt 0 -or $t -ge $Tentativas) { break }
            Write-Host "##INFO Aguardando o Office criar os atalhos ($t/$Tentativas)..."
            Start-Sleep -Seconds 5
        }

        # Alternativa final: monta o atalho direto do executavel do Office
        $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) | Where-Object { $_ }
        foreach ($app in $apps) {
            if ($feitos.ContainsKey($app.N)) { continue }
            $exe = $null
            foreach ($r in $roots) {
                foreach ($v in @('root\Office16', 'root\Office15', 'Office16', 'Office15', 'Office14')) {
                    $cand = Join-Path $r ('Microsoft Office\' + $v + '\' + $app.E)
                    if (Test-Path -LiteralPath $cand) { $exe = $cand; break }
                }
                if ($exe) { break }
            }
            if (-not $exe) { continue }
            $criado = $false
            $lnk = Join-Path $desk ($app.N + '.lnk')
            try {
                $ws = New-Object -ComObject WScript.Shell
                $sc = $ws.CreateShortcut($lnk)
                $sc.TargetPath = $exe
                $sc.WorkingDirectory = (Split-Path -Parent $exe)
                $sc.IconLocation = ($exe + ',0')
                $sc.Save()
                $criado = Test-Path -LiteralPath $lnk
            } catch {}
            if (-not $criado) {
                try {
                    $urlFile = Join-Path $desk ($app.N + '.url')
                    [IO.File]::WriteAllText($urlFile, ("[InternetShortcut]`r`nURL=file:///" + ($exe -replace '\\', '/') + "`r`nIconFile=" + $exe + "`r`nIconIndex=0`r`n"))
                    $criado = Test-Path -LiteralPath $urlFile
                } catch {}
            }
            if ($criado) { $copiados++; $feitos[$app.N] = 1; Write-Host "##INFO Atalho criado a partir do executavel: $($app.N)" }
        }

        if ($copiados -gt 0) {
            Write-Host "##INFO Atalhos do Office organizados: $copiados na pasta 'Office 365' da Area de Trabalho."
            $global:LASTEXITCODE = 0
        } else {
            Write-Host "##INFO Nenhum atalho do Office encontrado. Instale o Office e tente de novo."
            $global:LASTEXITCODE = 1
        }
    } catch {
        Write-Host "##INFO Atalhos do Office: $($_.Exception.Message)"
        $global:LASTEXITCODE = 1
    }
}
function Install-OfficeDeployment {

    $exe = $null
    $processo = $null

    try {
        Write-Host "##INFO Baixando e validando instalador do Office..."
        $exe = Get-OfficeInstaller

        if (-not $exe -or -not (Test-Path -LiteralPath $exe)) {
            throw "Instalador do Office não encontrado."
        }

        $regPath = "HKLM:\SOFTWARE\Microsoft\Office\ClickToRun\Configuration"
        $wordJaExistia = (Test-Path "$env:ProgramFiles\Microsoft Office\root\Office16\WINWORD.EXE") -or (Test-Path "${env:ProgramFiles(x86)}\Microsoft Office\root\Office16\WINWORD.EXE")
        $dataModificacaoAnterior = $null
        if ($wordJaExistia) {
            $arqWord = Get-Item "$env:ProgramFiles\Microsoft Office\root\Office16\WINWORD.EXE", "${env:ProgramFiles(x86)}\Microsoft Office\root\Office16\WINWORD.EXE" -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($arqWord) { $dataModificacaoAnterior = $arqWord.LastWriteTime }
        }

        Write-Host "##INFO Executando instalador do Office..."
        $processo = Start-Process -FilePath $exe -PassThru

        $officePids = New-Object 'System.Collections.Generic.HashSet[int]'
        [void]$officePids.Add([int]$processo.Id)

        $officeUiaReady = $false
        $officeConcluidoFechado = $false
        $instalacaoIniciada = $false
        $regexProcInstalador = '(?i)^(OfficeC2RClient|OfficeSetup|setup)(\.exe)?$'
        $inicio = Get-Date
        $timeoutMinutos = 60

        try {
            Add-Type -AssemblyName UIAutomationClient -ErrorAction Stop
            Add-Type -AssemblyName UIAutomationTypes -ErrorAction Stop
            $officeUiaReady = $true
        }
        catch {
            Write-Host "##INFO UI Automation indisponivel."
        }

        while ($true) {

            $tempoDecorridoSegundos = ((Get-Date) - $inicio).TotalSeconds

            if (($tempoDecorridoSegundos / 60) -gt $timeoutMinutos) {
                Write-Host "##INFO Tempo limite atingido. Encerrando instalador."
                Get-Process -Name "OfficeC2RClient", "OfficeSetup*" -ErrorAction SilentlyContinue |
                    Stop-Process -Force -ErrorAction SilentlyContinue
                break
            }

            $listaProcessos = @(Get-CimInstance Win32_Process -ErrorAction SilentlyContinue)

            $novos = $true
            while ($novos) {
                $novos = $false
                foreach ($item in $listaProcessos) {
                    $parentId = [int]$item.ParentProcessId
                    $processId = [int]$item.ProcessId
                    if ($officePids.Contains($parentId) -and -not $officePids.Contains($processId)) {
                        [void]$officePids.Add($processId)
                        $novos = $true
                    }
                }
            }

            foreach ($p in $listaProcessos) {
                if ($p.Name -match '(?i)^(OfficeC2RClient|OfficeSetup|setup)\.exe$') {
                    [void]$officePids.Add([int]$p.ProcessId)
                }
            }

            $processosVivos = @(
                $listaProcessos | Where-Object {
                    $officePids.Contains([int]$_.ProcessId) -and
                    $_.Name -notmatch '(?i)^OfficeClickToRun\.exe$'
                }
            )

            $janelasOfficeAbertas = @(
                Get-Process -Name "OfficeC2RClient", "OfficeSetup*" -ErrorAction SilentlyContinue |
                Where-Object { $_.MainWindowHandle -ne [IntPtr]::Zero }
            )

            $cenarioAtivo = (Get-ItemProperty -Path $regPath -Name "ExecutingScenario" -ErrorAction SilentlyContinue).ExecutingScenario

            if ($cenarioAtivo -or $janelasOfficeAbertas.Count -gt 0 -or $processosVivos.Count -gt 0) {
                $instalacaoIniciada = $true
            }

            if (-not $instalacaoIniciada -and $tempoDecorridoSegundos -lt 45) {
                Start-Sleep -Seconds 2
                continue
            }

            if (-not $instalacaoIniciada -and $tempoDecorridoSegundos -ge 45 -and $processosVivos.Count -eq 0 -and -not $cenarioAtivo) {
                break
            }

            if ($instalacaoIniciada -and $processosVivos.Count -eq 0 -and $janelasOfficeAbertas.Count -eq 0 -and -not $cenarioAtivo) {
                break
            }

            if ($officeUiaReady -and -not $officeConcluidoFechado) {
                try {
                    $janelas = [System.Windows.Automation.AutomationElement]::RootElement.FindAll(
                        [System.Windows.Automation.TreeScope]::Children,
                        [System.Windows.Automation.Condition]::TrueCondition
                    )

                    foreach ($janela in $janelas) {

                        $pidJanela = [int]$janela.Current.ProcessId
                        $tituloJanela = [string]$janela.Current.Name
                        $nomeProc = (Get-Process -Id $pidJanela -ErrorAction SilentlyContinue).ProcessName

                        if (
                            -not $officePids.Contains($pidJanela) -and
                            $nomeProc -notmatch $regexProcInstalador -and
                            $tituloJanela -notmatch '(?i)(Office|Microsoft 365)'
                        ) { continue }

                        $elementos = @($janela)
                        $descendentes = $janela.FindAll(
                            [System.Windows.Automation.TreeScope]::Descendants,
                            [System.Windows.Automation.Condition]::TrueCondition
                        )
                        foreach ($elemento in $descendentes) { $elementos += $elemento }

                        $nomes = New-Object System.Collections.Generic.List[string]
                        $botoesFechar = New-Object System.Collections.ArrayList

                        foreach ($elemento in $elementos) {
                            try {
                                $nome = [string]$elemento.Current.Name
                                if ($nome) { [void]$nomes.Add($nome) }

                                if (
                                    $nome -match '^(?i:Fechar|Close|Concluir|Finish|Finalizar|Done)$' -and
                                    $elemento.Current.IsEnabled
                                ) {
                                    [void]$botoesFechar.Add($elemento)
                                }
                            }
                            catch {}
                        }

                        $textoJanela = [string]::Join(' ', $nomes.ToArray())

                        $instalacaoConcluida = $textoJanela -match (
                            '(?i)(tudo pronto|all set|pronto para usar|' +
                            'instalad[oa] agora|foram instalados|installed|' +
                            'conclu[ií]d[oa]|finalizada|complete)'
                        )

                        if (-not $instalacaoConcluida -and -not $cenarioAtivo -and $tempoDecorridoSegundos -gt 45) {
                            $arqWordAtual = Get-Item "$env:ProgramFiles\Microsoft Office\root\Office16\WINWORD.EXE", "${env:ProgramFiles(x86)}\Microsoft Office\root\Office16\WINWORD.EXE" -ErrorAction SilentlyContinue | Select-Object -First 1
                            if ($arqWordAtual -and ($arqWordAtual.LastWriteTime -ne $dataModificacaoAnterior)) {
                                $instalacaoConcluida = $true
                            }
                        }

                        if (-not $instalacaoConcluida) { continue }

                        Write-Host "##INFO Tela de conclusao detectada."

                        foreach ($botao in $botoesFechar) {
                            try {
                                $botao.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern).Invoke()
                                $officeConcluidoFechado = $true
                                break
                            } catch {}
                            try {
                                $botao.GetCurrentPattern([System.Windows.Automation.LegacyIAccessiblePattern]::Pattern).DoDefaultAction()
                                $officeConcluidoFechado = $true
                                break
                            } catch {}
                        }

                        if (-not $officeConcluidoFechado) {
                            try {
                                $janela.GetCurrentPattern([System.Windows.Automation.WindowPattern]::Pattern).Close()
                                $officeConcluidoFechado = $true
                            } catch {}
                        }

                        if (-not $officeConcluidoFechado) {
                            Stop-Process -Id $pidJanela -Force -ErrorAction SilentlyContinue
                            $officeConcluidoFechado = $true
                        }

                        Start-Sleep -Seconds 3
                        Get-Process -Name "OfficeC2RClient", "OfficeSetup*" -ErrorAction SilentlyContinue |
                            Stop-Process -Force -ErrorAction SilentlyContinue

                        Write-Host "##INFO Janela de conclusao fechada."
                        break
                    }
                }
                catch {
                    Write-Verbose "Erro na verificacao da interface: $($_.Exception.Message)"
                }
            }

            if ($officeConcluidoFechado) { break }

            Start-Sleep -Seconds 2
        }

        # ===== BLOCO 2: segunda checagem da tela de conclusao (dupla verificacao) =====
        try {
            $regexConclusao2 = '(?i)(tudo (pronto|certo)|voc[eê] est[aá] pronto|est[aá] instalad[oa]|instalad[oa] agora|foram instalados|all set|installed|conclu[ií]d[oa]|finalizad[oa]|complete)'
            $limpas = 0
            $viuCenario2 = $false
            $estavel2 = 0
            $limite2 = (Get-Date).AddMinutes(10)
            $logado = $false

            while ($limpas -lt 2 -and (Get-Date) -lt $limite2) {
                Start-Sleep -Seconds 5

                $cenario2 = (Get-ItemProperty -Path $regPath -Name "ExecutingScenario" -ErrorAction SilentlyContinue).ExecutingScenario
                if ($cenario2) { $viuCenario2 = $true; $estavel2 = 0 }
                elseif ($viuCenario2) { $estavel2++ }

                $wordOk2 = (Test-Path "$env:ProgramFiles\Microsoft Office\root\Office16\WINWORD.EXE") -or
                           (Test-Path "${env:ProgramFiles(x86)}\Microsoft Office\root\Office16\WINWORD.EXE")
                $estadoConcluido2 = $viuCenario2 -and $estavel2 -ge 3 -and $wordOk2

                $procs2 = @(Get-Process -Name "OfficeC2RClient", "OfficeSetup*" -ErrorAction SilentlyContinue |
                            Where-Object { $_.MainWindowHandle -ne [IntPtr]::Zero })

                if ($cenario2) { $limpas = 0; continue }

                if ($procs2.Count -gt 0) {
                    $limpas = 0
                    foreach ($p2 in $procs2) {
                        try {
                            $el = [System.Windows.Automation.AutomationElement]::FromHandle($p2.MainWindowHandle)
                            $todos = @($el) + @($el.FindAll([System.Windows.Automation.TreeScope]::Descendants, [System.Windows.Automation.Condition]::TrueCondition))
                            $textos = @($todos | ForEach-Object { try { [string]$_.Current.Name } catch {} } | Where-Object { $_ })
                            $texto2 = [string]::Join(' ', $textos)
                            if (-not $logado) {
                                $cortado = $texto2.Substring(0, [Math]::Min(300, $texto2.Length))
                                Write-Host "##INFO [Checagem 2] Texto lido da janela: $cortado"
                                $logado = $true
                            }
                            if ($texto2 -match $regexConclusao2 -or $estadoConcluido2) {
                                Write-Host "##INFO [Checagem 2] Tela de conclusao ainda aberta. Fechando."
                                $botao = $todos | Where-Object { try { $_.Current.Name -match '^(?i:Fechar|Close|Concluir|Finish|Finalizar|Done)$' -and $_.Current.IsEnabled } catch { $false } } | Select-Object -First 1
                                $fechou = $false
                                if ($botao) {
                                    try { $botao.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern).Invoke(); $fechou = $true } catch {}
                                }
                                if (-not $fechou) { try { [void]$p2.CloseMainWindow(); $fechou = $true } catch {} }
                                if (-not $fechou) { Stop-Process -Id $p2.Id -Force -ErrorAction SilentlyContinue }
                            }
                        } catch {}
                    }
                    continue
                }

                $limpas++
                Write-Host "##INFO [Checagem 2] Nenhuma janela do Office aberta ($limpas de 2)."
            }
            if ($limpas -ge 2) { Write-Host "##INFO [Checagem 2] Confirmado: tela de conclusao fechada." }
            else { Write-Host "##INFO [Checagem 2] Tempo da verificacao esgotado. Seguindo." }
        } catch {
            Write-Host "##INFO [Checagem 2] Erro na verificacao: $($_.Exception.Message)"
        }

        $processo.Refresh()

        if ($officeConcluidoFechado) {
            $exitCode = 0
        }
        elseif ($processo.HasExited) {
            $exitCode = [int]$processo.ExitCode
        }
        else {
            $exitCode = 0
        }

        if ($exitCode -eq 3010) { $exitCode = 0 }

        $global:LASTEXITCODE = $exitCode

        if ($global:LASTEXITCODE -eq 0) {

            Write-Host "##INFO Instalacao do Office finalizada."

            Copy-OfficeShortcuts -Tentativas 4
            $global:LASTEXITCODE = 0
        }
        else {
            Write-Host "##INFO Instalador retornou codigo: $exitCode"
            $ec = Convert-RawToErr $exitCode
            if ($ec -eq 19) { $ec = 21 }
            Set-Falha $ec "Office (codigo $exitCode)"
        }
    }
    catch {
        Write-Host "##INFO Erro na instalacao do Office: $($_.Exception.Message)"
        Set-Falha 19 ("Office: " + ($_.Exception.Message -replace '\s+', ' '))
    }
    finally {
        if ($exe -and (Test-Path -LiteralPath $exe)) {
            Remove-Item -LiteralPath $exe -Force -ErrorAction SilentlyContinue
        }
        Write-Host "##INFO Ativando Office 365"
        Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -Wait
        $global:LASTEXITCODE = 0
    }
}

function Set-TaskbarChromeLayout {

    Write-Host "##INFO Configurando icones da barra de tarefas..."

    $chromePaths = @(
        "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
        "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
        "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
    )

    $chromeExe = $chromePaths |
        Where-Object { $_ -and (Test-Path -LiteralPath $_) } |
        Select-Object -First 1

    $chromeLnk = @(
        "$env:ALLUSERSPROFILE\Microsoft\Windows\Start Menu\Programs\Google Chrome.lnk",
        "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Google Chrome.lnk"
    ) | Where-Object {
        Test-Path -LiteralPath $_
    } | Select-Object -First 1

    if (-not $chromeLnk -and $chromeExe) {

        $chromeLnk = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Google Chrome.lnk"

        $shell = New-Object -ComObject WScript.Shell
        $shortcut = $shell.CreateShortcut($chromeLnk)

        $shortcut.TargetPath = $chromeExe
        $shortcut.WorkingDirectory = Split-Path $chromeExe
        $shortcut.Description = "Google Chrome"
        $shortcut.Save()
    }

    $explorerLnk = @(
        "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\System Tools\File Explorer.lnk",
        "$env:ALLUSERSPROFILE\Microsoft\Windows\Start Menu\Programs\System Tools\File Explorer.lnk"
    ) | Where-Object {
        Test-Path -LiteralPath $_
    } | Select-Object -First 1

    if (-not $explorerLnk) {

        $explorerLnk = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\File Explorer.lnk"

        $shell = New-Object -ComObject WScript.Shell
        $shortcut = $shell.CreateShortcut($explorerLnk)

        $shortcut.TargetPath = "$env:WINDIR\explorer.exe"
        $shortcut.WorkingDirectory = "$env:WINDIR"
        $shortcut.Description = "Explorador de Arquivos"
        $shortcut.Save()
    }

    $pinCode = @"
using System;
using System.Runtime.InteropServices;

public class TaskbarPinner
{
    [DllImport("shell32.dll", CharSet = CharSet.Unicode)]
    static extern IntPtr ILCreateFromPath(string path);

    [DllImport("shell32.dll")]
    static extern void ILFree(IntPtr pidl);

    [ComImport]
    [Guid("0DD79AE2-D156-45D4-9EEB-3B549769E940")]
    [InterfaceType(ComInterfaceType.InterfaceIsIUnknown)]
    interface IPinnedList3
    {
        void EnumObjects();
        void GetPinnableInfo();
        void IsPinnable();
        void Resolve();
        void LegacyModify();
        void GetChangeCount();
        void IsPinned();
        void GetPinnedItem();
        void GetAppIDForPinnedItem();
        void ItemChangeNotify();
        void UpdateForRemovedItemsAsNecessary();
        void PinShellLink();
        void GetPinnedItemForAppID();
        [PreserveSig]
        int Modify(IntPtr unpin, IntPtr pin, int caller);
    }

    public static int Pin(string path)
    {
        IntPtr pidl = IntPtr.Zero;
        IPinnedList3 list = null;

        try
        {
            pidl = ILCreateFromPath(path);

            if (pidl == IntPtr.Zero)
                return unchecked((int)0x80070002);

            Type t = Type.GetTypeFromCLSID(
                new Guid("90AA3A4E-1CBA-4233-B8BB-535773D48449")
            );

            list = (IPinnedList3)Activator.CreateInstance(t);

            return list.Modify(IntPtr.Zero, pidl, 4);
        }
        catch (Exception ex)
        {
            return Marshal.GetHRForException(ex);
        }
        finally
        {
            if (list != null && Marshal.IsComObject(list))
                Marshal.ReleaseComObject(list);

            if (pidl != IntPtr.Zero)
                ILFree(pidl);
        }
    }
}
"@

    try {

        Add-Type -TypeDefinition $pinCode -ErrorAction Stop

        $items = @(
            @{ Nome = "Explorador de Arquivos"; Caminho = $explorerLnk },
            @{ Nome = "Google Chrome"; Caminho = $chromeLnk }
        )

        foreach ($item in $items) {

            if (-not $item.Caminho -or
                -not (Test-Path -LiteralPath $item.Caminho)) {

                Write-Host "##ERRO $($item.Nome): atalho nao encontrado."
                continue
            }

            $result = [TaskbarPinner]::Pin($item.Caminho)

            if ($result -eq 0) {
                Write-Host "##INFO $($item.Nome): solicitacao enviada."
            }
            else {
                $hex = "0x{0:X8}" -f ($result -band 0xFFFFFFFF)
                Write-Host "##ERRO $($item.Nome): $hex"
            }
        }

    }
    catch {
        Write-Host "##ERRO COM: $($_.Exception.Message)"
    }

    Write-Host "##INFO Configuracao finalizada."
}
'@
$appInstallHelpers = $energiaCode + "`r`n" + $errCatalogCode + "`r`n" + $progTableCode + "`r`n" + $appInstallHelpers

function Initialize-SafeWinForms {
    # Evita a janela do .NET "Ocorreu uma excecao nao tratada... Continuar / Encerrar":
    # erros dentro de eventos da interface passam a ser gravados em %TEMP%\assistente_erros.log
    try { Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop } catch {}
    try { [System.Windows.Forms.Application]::SetUnhandledExceptionMode([System.Windows.Forms.UnhandledExceptionMode]::CatchException) } catch {}
    try {
        [System.Windows.Forms.Application]::add_ThreadException({
            param($sender, $e)
            try { Add-Content -Path (Join-Path $env:TEMP 'assistente_erros.log') -Value ("{0:yyyy-MM-dd HH:mm:ss}  {1}" -f (Get-Date), $e.Exception.Message) } catch {}
        })
    } catch {}
}
function W($id) { "Install-AppFallback -Id '$id'" }


# =====================================================================
# SEÇÃO 3: ROTEAMENTO DE INTERFACE (CARREGA APENAS O MODO ESCOLHIDO)
# =====================================================================
# =====================================================================
# SEÇÃO 2.5: MOTOR COMPARTILHADO DOS 3 MODOS (FULL, COMPACTO e GTA 6)
# Tudo que era igual nos 3 modos mora aqui, em um lugar so. Cada modo
# apenas desenha a tela e preenche $UI (cores e tamanhos).
# =====================================================================
$global:tasks = New-Object System.Collections.ArrayList
$global:totalEtapas = 0
$global:etapaAtual = 0
$global:isBatchTask = $false
$global:appStartTime = Get-Date
$global:lastTaskDuration = ""
$global:tickN = 0
$global:progressVal = 0
$global:progressMax = 100
$global:progressTarget = 0
$global:RelItens = New-Object System.Collections.ArrayList
$global:RetomadaRegistrada = $false
$UI = @{ ProgressWidth = 1072; LogLineMin = 14; ThumbMin = 26 }

function Format-ElapsedDuration([TimeSpan]$ts) {
    if ($ts.TotalHours -ge 1) {
        return "{0:00}h {1:00}m {2:00}s" -f [int][Math]::Floor($ts.TotalHours), $ts.Minutes, $ts.Seconds
    }
    return "{0:00}m {1:00}s" -f $ts.Minutes, $ts.Seconds
}

function Log($msg) {
    try {
        $logBox.AppendText((Get-Date -Format 'HH:mm:ss') + "  " + $msg + "`r`n")
        $logBox.SelectionStart = $logBox.Text.Length
        $logBox.ScrollToCaret()
        Update-CustomScroll
    } catch {}
}

function Update-CustomProgress($val) {
    $global:progressVal = [Math]::Max(0.0, [Math]::Min([double]$val, [double]$global:progressMax))
    if ($global:progressMax -gt 0) { $progressBarFill.Width = [int](($global:progressVal / $global:progressMax) * $UI.ProgressWidth) }
}

function Get-LogVisibleLines { return [Math]::Max(1, [int][Math]::Floor($logBox.ClientSize.Height / [Math]::Max($UI.LogLineMin, $logBox.Font.Height))) }

function Update-CustomScroll {
    if (-not $logBox.IsHandleCreated) { return }
    $totalLines = [int][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00BA, [IntPtr]::Zero, [IntPtr]::Zero)
    $firstVisible = [int][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00CE, [IntPtr]::Zero, [IntPtr]::Zero)
    $visibleLines = Get-LogVisibleLines; $trackHeight = $customScrollBg.Height - 4
    if ($totalLines -le $visibleLines) { $customScrollThumb.Height = $trackHeight; $customScrollThumb.Top = 2; return }
    $thumbHeight = [Math]::Max($UI.ThumbMin, [int](($visibleLines / $totalLines) * $trackHeight)); $customScrollThumb.Height = $thumbHeight
    $ratio = [Math]::Max(0.0, [Math]::Min(1.0, $firstVisible / [Math]::Max(1, $totalLines - $visibleLines)))
    $customScrollThumb.Top = 2 + [int]($ratio * ($trackHeight - $thumbHeight))
}

function Set-LogScrollByThumbTop([int]$desiredTop) {
    if (-not $logBox.IsHandleCreated) { return }
    $totalLines = [int][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00BA, [IntPtr]::Zero, [IntPtr]::Zero)
    $firstVisible = [int][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00CE, [IntPtr]::Zero, [IntPtr]::Zero)
    $visibleLines = Get-LogVisibleLines; if ($totalLines -le $visibleLines) { return }
    $maxThumbTop = [Math]::Max(1, ($customScrollBg.Height - 4) - $customScrollThumb.Height)
    $clampedTop = [Math]::Max(2, [Math]::Min(2 + $maxThumbTop, $desiredTop)); $customScrollThumb.Top = $clampedTop
    $targetLine = [int][Math]::Round((($clampedTop - 2) / $maxThumbTop) * ($totalLines - $visibleLines))
    $delta = $targetLine - $firstVisible
    if ($delta -ne 0) { [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$delta) }
}

function Passo($n, $tot, $nome, $cmd, $real = $false) {
    $teste = $false
    try { if ((-not $real) -and $chkTeste -and $chkTeste.Checked) { $teste = $true } } catch {}
    if ($teste) {
        $cmdSeguro = ([string]$cmd).Replace("'", "''")
        return "Write-Host '##AGORA [$n/$tot] $nome'; `$global:LASTEXITCODE = 0; Invoke-SimulacaoTeste -Cmd '$cmdSeguro'; Write-Host '##TESTE $nome'"
    }
    "Write-Host '##AGORA [$n/$tot] $nome'; `$global:LASTEXITCODE = 0; `$global:ErrCode = 0; `$global:ErrDet = ''; $cmd; `$c = `$global:LASTEXITCODE; " +
    "if (`$c -eq 0) { Write-Host '##OK $nome' } elseif (`$c -eq -1978335189) { Write-Host '##JA $nome' } " +
    "else { Write-Host (Format-ErroLinha '$nome' `$c); `$global:falhou = 1 }"
}

function Lote($passos) { "`$global:falhou = 0; " + ($passos -join "; ") + "; `$global:LASTEXITCODE = [int]`$global:falhou" }

# ---------------------------------------------------------------------
# Fila persistente: se o PC reiniciar no meio, o programa volta sozinho e retoma
# ---------------------------------------------------------------------
function Get-FilaPath { Join-Path (Get-AssistDir) 'fila.json' }

function Read-Fila {
    try {
        $p = Get-FilaPath
        if (Test-Path -LiteralPath $p) {
            $j = [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8) | ConvertFrom-Json
            if ($j.itens) { return @($j.itens) }
        }
    } catch {}
    return @()
}

function Write-Fila($itens) {
    try {
        $o = @{ modo = "$ModoExecucao"; itens = @($itens) }
        [IO.File]::WriteAllText((Get-FilaPath), ($o | ConvertTo-Json -Depth 4), (New-Object System.Text.UTF8Encoding($false)))
        [IO.File]::WriteAllText((Join-Path (Get-AssistDir) 'modo.txt'), "$ModoExecucao", (New-Object System.Text.UTF8Encoding($false)))
    } catch {}
}

function Register-RetomadaTask {
    try {
        $usr = "$env:USERDOMAIN\$env:USERNAME"
        $act = New-ScheduledTaskAction -Execute 'cmd.exe' -Argument ('/c ""' + $env:INSTALLER_FILE + '" /RESUME"')
        $trg = New-ScheduledTaskTrigger -AtLogOn -User $usr
        try { $trg.Delay = 'PT30S' } catch {}
        $pri = New-ScheduledTaskPrincipal -UserId $usr -LogonType Interactive -RunLevel Highest
        Register-ScheduledTask -TaskName 'AssistenteRetomar' -Action $act -Trigger $trg -Principal $pri -Force | Out-Null
    } catch {}
}

function Unregister-RetomadaTask {
    $global:RetomadaRegistrada = $false
    try { Unregister-ScheduledTask -TaskName 'AssistenteRetomar' -Confirm:$false -ErrorAction SilentlyContinue } catch {}
}

function Save-FilaItem($Id, $Nome, $Script, $Total) {
    try {
        $itens = @(Read-Fila)
        $itens += [pscustomobject]@{ Id = "$Id"; Nome = "$Nome"; Script = "$Script"; Total = [int]$Total }
        Write-Fila $itens
        if (-not $global:RetomadaRegistrada) { Register-RetomadaTask; $global:RetomadaRegistrada = $true }
    } catch {}
}

function Remove-FilaItem($Id) {
    try {
        $itens = @(Read-Fila | Where-Object { $_.Id -ne $Id })
        Write-Fila $itens
        if ($itens.Count -eq 0) { Unregister-RetomadaTask }
    } catch {}
}

function Clear-Fila { Write-Fila @() }

function Invoke-RetomarFila {
    $itens = @(Read-Fila)
    if ($itens.Count -eq 0) { return }
    $auto = ($env:ASSIST_RESUME -eq '1')
    if (-not $auto) {
        $resp = [System.Windows.Forms.MessageBox]::Show("Foram encontradas $($itens.Count) tarefa(s) interrompidas (o computador reiniciou ou o programa foi fechado no meio).`n`nSim = retomar agora`nNao = descartar", "Retomar tarefas", [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
        if ($resp -ne [System.Windows.Forms.DialogResult]::Yes) { Clear-Fila; Unregister-RetomadaTask; Log "Tarefas interrompidas descartadas."; return }
    }
    Log "Retomando $($itens.Count) tarefa(s) interrompida(s)..."
    Clear-Fila
    foreach ($i in $itens) { Start-Task $i.Nome $i.Script -total ([int]$i.Total) }
}

function Initialize-DarkDialogs {
    # Prepara o tema escuro das janelas de escolha (barra de titulo e barras de rolagem escuras)
    if ($global:DarkDlgPronto) { return }
    $global:DarkDlgPronto = $true
    try {
        if (-not ('DwmDark' -as [type])) {
            Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class DwmDark {
    [DllImport("dwmapi.dll")] static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int val, int size);
    [DllImport("uxtheme.dll", CharSet = CharSet.Unicode)] static extern int SetWindowTheme(IntPtr hWnd, string subApp, string subIdList);
    public static void Title(IntPtr h) { int v = 1; DwmSetWindowAttribute(h, 20, ref v, 4); DwmSetWindowAttribute(h, 19, ref v, 4); }
    public static void Control(IntPtr h) { SetWindowTheme(h, "DarkMode_Explorer", null); }
}
'@
        }
    } catch {}
}

function New-DarkForm($titulo, [int]$w, [int]$h) {
    Initialize-DarkDialogs
    $f = New-Object System.Windows.Forms.Form
    $f.Text = $titulo
    $f.StartPosition = 'CenterParent'
    $f.FormBorderStyle = 'FixedDialog'
    $f.MaximizeBox = $false; $f.MinimizeBox = $false; $f.ShowInTaskbar = $false
    $f.ClientSize = New-Object System.Drawing.Size($w, $h)
    $f.BackColor = $UI.DlgBack
    $f.ForeColor = $UI.DlgFore
    $f.Font = New-Object System.Drawing.Font('Segoe UI', 9.5)
    $f.Add_Shown({ try { [DwmDark]::Title($this.Handle) } catch {} })
    return $f
}

function New-DarkButton($texto, [int]$x, [int]$y, [int]$w, [int]$h, [bool]$destaque = $false) {
    $b = New-Object System.Windows.Forms.Button
    $b.Text = $texto
    $b.Location = New-Object System.Drawing.Point($x, $y)
    $b.Size = New-Object System.Drawing.Size($w, $h)
    $b.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $b.FlatAppearance.BorderSize = 0
    $b.Font = New-Object System.Drawing.Font('Segoe UI', 9.5, [System.Drawing.FontStyle]::Bold)
    $b.Cursor = [System.Windows.Forms.Cursors]::Hand
    if ($destaque) {
        $ac = $UI.DlgAccent
        $b.BackColor = $ac
        $b.FlatAppearance.MouseOverBackColor = [System.Windows.Forms.ControlPaint]::Light($ac, 0.25)
        if (($ac.R * 0.299 + $ac.G * 0.587 + $ac.B * 0.114) -gt 150) { $b.ForeColor = [System.Drawing.Color]::Black } else { $b.ForeColor = [System.Drawing.Color]::White }
    } else {
        $b.BackColor = $UI.DlgBtn
        $b.ForeColor = $UI.DlgFore
        $b.FlatAppearance.MouseOverBackColor = $UI.DlgHover
    }
    return $b
}

function Show-DarkChoice {
    # Janela escura com botoes personalizados. Devolve o numero do botao clicado (0, 1, 2...) ou -1 se fechar.
    param([string]$Titulo, [string]$Texto, [string[]]$Botoes, [int]$Destaque = -1, $Dono = $null)
    $f = New-DarkForm $Titulo 580 230
    $l = New-Object System.Windows.Forms.Label
    $l.Text = $Texto
    $l.Location = New-Object System.Drawing.Point(24, 20)
    $l.Size = New-Object System.Drawing.Size(532, 140)
    $l.ForeColor = $UI.DlgFore
    $f.Controls.Add($l)
    $x = 580 - 24
    $ultimo = $null
    for ($i = $Botoes.Count - 1; $i -ge 0; $i--) {
        $w = [Math]::Max(110, 22 + 9 * $Botoes[$i].Length)
        $x -= $w
        $b = New-DarkButton $Botoes[$i] $x 178 $w 36 ($i -eq $Destaque)
        $b.Name = [string]$i
        $b.Add_Click({ $fm = $this.FindForm(); $fm.Tag = [int]$this.Name; $fm.Close() })
        $f.Controls.Add($b)
        if (-not $ultimo) { $ultimo = $b }
        $x -= 10
    }
    $f.CancelButton = $ultimo
    $own = $Dono; if (-not $own) { $own = $form }
    [void]$f.ShowDialog($own)
    $r = $f.Tag
    $f.Dispose()
    if ($null -eq $r) { return -1 }
    return [int]$r
}

function Show-DarkInput {
    param([string]$Titulo, [string]$Texto, [string]$Padrao = '', $Dono = $null)
    $f = New-DarkForm $Titulo 460 170
    $l = New-Object System.Windows.Forms.Label
    $l.Text = $Texto; $l.Location = New-Object System.Drawing.Point(24, 16); $l.Size = New-Object System.Drawing.Size(412, 24); $l.ForeColor = $UI.DlgFore
    $f.Controls.Add($l)
    $t = New-Object System.Windows.Forms.TextBox
    $t.Name = 'txt'; $t.Text = $Padrao; $t.Location = New-Object System.Drawing.Point(24, 50); $t.Size = New-Object System.Drawing.Size(412, 26)
    $t.BackColor = $UI.DlgPanel; $t.ForeColor = $UI.DlgFore; $t.BorderStyle = 'FixedSingle'
    $f.Controls.Add($t)
    $ok = New-DarkButton 'Criar' 220 108 100 34 $true
    $ca = New-DarkButton 'Cancelar' 336 108 100 34 $false
    $ok.Add_Click({ $fm = $this.FindForm(); $fm.Tag = $fm.Controls['txt'].Text; $fm.Close() })
    $ca.Add_Click({ $this.FindForm().Close() })
    $f.Controls.Add($ok); $f.Controls.Add($ca)
    $f.AcceptButton = $ok; $f.CancelButton = $ca
    $f.Add_Shown({ $this.Controls['txt'].Focus(); $this.Controls['txt'].SelectAll() })
    $own = $Dono; if (-not $own) { $own = $form }
    [void]$f.ShowDialog($own)
    $r = $f.Tag
    $f.Dispose()
    if ($r) { return [string]$r }
    return $null
}

function Add-FilhosPasta($node) {
    $node.Nodes.Clear()
    try {
        foreach ($d in ([IO.Directory]::GetDirectories([string]$node.Tag) | Sort-Object)) {
            try {
                $attr = [IO.File]::GetAttributes($d)
                if (($attr -band [IO.FileAttributes]::Hidden) -or ($attr -band [IO.FileAttributes]::System)) { continue }
            } catch { continue }
            $n = New-Object System.Windows.Forms.TreeNode ([IO.Path]::GetFileName($d))
            $n.Tag = $d
            [void]$n.Nodes.Add('...')
            [void]$node.Nodes.Add($n)
        }
    } catch {}
}

function Expand-ParaCaminho($tree, [string]$path) {
    try {
        $partes = @($path.TrimEnd('\') -split '\\' | Where-Object { $_ })
        if ($partes.Count -eq 0) { return }
        $raiz = $partes[0] + '\'
        $no = $null
        foreach ($n in $tree.Nodes) { if (([string]$n.Tag) -ieq $raiz) { $no = $n; break } }
        if (-not $no) { return }
        for ($i = 1; $i -lt $partes.Count; $i++) {
            if ($no.Nodes.Count -eq 1 -and $no.Nodes[0].Text -eq '...') { Add-FilhosPasta $no }
            $prox = $null
            foreach ($c in $no.Nodes) { if ($c.Text -ieq $partes[$i]) { $prox = $c; break } }
            if (-not $prox) { break }
            $no = $prox
        }
        $p = $no.Parent
        while ($p) { $p.Expand(); $p = $p.Parent }
        $tree.SelectedNode = $no
        $no.EnsureVisible()
    } catch {}
}

function Select-PastaDrivers {
    # Janela escura para escolher a pasta (substitui a janela branca padrao do Windows)
    param([string]$Modo)
    $backup = ($Modo -eq 'Backup')
    $titulo = 'Restaurar drivers - escolha a pasta do backup'
    $info = "Escolha a pasta do backup de drivers que sera restaurado (a pasta do backup, ou a pasta que guarda varios backups)."
    if ($backup) {
        $titulo = 'Backup de drivers - escolha onde salvar'
        $info = "Escolha ONDE salvar o backup dos drivers (de preferencia um pendrive ou HD externo). Sera criada uma subpasta com o nome do PC e a data."
    }
    $f = New-DarkForm $titulo 660 540
    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Text = $info; $lbl.Location = New-Object System.Drawing.Point(20, 16); $lbl.Size = New-Object System.Drawing.Size(620, 44); $lbl.ForeColor = $UI.DlgFore
    $f.Controls.Add($lbl)
    $txt = New-Object System.Windows.Forms.TextBox
    $txt.Name = 'txtPath'; $txt.ReadOnly = $true; $txt.Location = New-Object System.Drawing.Point(20, 64); $txt.Size = New-Object System.Drawing.Size(620, 26)
    $txt.BackColor = $UI.DlgPanel; $txt.ForeColor = $UI.DlgFore; $txt.BorderStyle = 'FixedSingle'
    $ini = $env:BATDRIVE + '\'
    if (-not $env:BATDRIVE) { $ini = $env:SystemDrive + '\' }
    if (Test-Path -LiteralPath ($env:BATDRIVE + '\Backup_Drivers')) { $ini = $env:BATDRIVE + '\Backup_Drivers' }
    $txt.Tag = $ini
    $f.Controls.Add($txt)
    $tree = New-Object System.Windows.Forms.TreeView
    $tree.Name = 'tree'; $tree.Location = New-Object System.Drawing.Point(20, 100); $tree.Size = New-Object System.Drawing.Size(620, 340)
    $tree.BackColor = $UI.DlgPanel; $tree.ForeColor = $UI.DlgFore; $tree.BorderStyle = 'None'; $tree.HideSelection = $false
    $tree.ShowLines = $true; $tree.LineColor = $UI.DlgMuted; $tree.ItemHeight = 24
    $tree.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    foreach ($dr in [IO.DriveInfo]::GetDrives()) {
        try {
            if (-not $dr.IsReady) { continue }
            $rot = $dr.VolumeLabel
            if ($rot) { $textoNo = ("{0}  ({1})" -f $dr.Name, $rot) } else { $textoNo = $dr.Name }
            $n = New-Object System.Windows.Forms.TreeNode $textoNo
            $n.Tag = $dr.Name
            [void]$n.Nodes.Add('...')
            [void]$tree.Nodes.Add($n)
        } catch {}
    }
    $tree.Add_BeforeExpand({ param($s, $e) try { if ($e.Node.Nodes.Count -eq 1 -and $e.Node.Nodes[0].Text -eq '...') { Add-FilhosPasta $e.Node } } catch {} })
    $tree.Add_AfterSelect({ param($s, $e) try { $fm = $s.FindForm(); $fm.Controls['txtPath'].Text = [string]$e.Node.Tag; $fm.Controls['btnOk'].Enabled = $true } catch {} })
    $f.Controls.Add($tree)

    $btnOk = New-DarkButton 'Selecionar' 368 462 130 36 $true
    $btnOk.Name = 'btnOk'; $btnOk.Enabled = $false
    $btnOk.Add_Click({ $fm = $this.FindForm(); $fm.Tag = $fm.Controls['txtPath'].Text; $fm.Close() })
    $btnCa = New-DarkButton 'Cancelar' 510 462 130 36 $false
    $btnCa.Add_Click({ $this.FindForm().Close() })
    $f.Controls.Add($btnOk); $f.Controls.Add($btnCa)
    $f.AcceptButton = $btnOk; $f.CancelButton = $btnCa

    if ($backup) {
        $btnNova = New-DarkButton 'Nova pasta' 20 462 130 36 $false
        $btnNova.Add_Click({
            $fm = $this.FindForm(); $tr = $fm.Controls['tree']; $sel = $tr.SelectedNode
            if (-not $sel) { return }
            $nome = Show-DarkInput 'Nova pasta' 'Nome da nova pasta:' 'Backup_Drivers' $fm
            if (-not $nome) { return }
            foreach ($c in [IO.Path]::GetInvalidFileNameChars()) { $nome = $nome.Replace([string]$c, '') }
            $nome = $nome.Trim()
            if (-not $nome) { return }
            try {
                [void][IO.Directory]::CreateDirectory((Join-Path ([string]$sel.Tag) $nome))
                Add-FilhosPasta $sel
                $sel.Expand()
                foreach ($c in $sel.Nodes) { if ($c.Text -ieq $nome) { $tr.SelectedNode = $c; break } }
            } catch { [void](Show-DarkChoice 'Nova pasta' ('Nao foi possivel criar a pasta: ' + $_.Exception.Message) @('OK') 0 $fm) }
        })
        $f.Controls.Add($btnNova)
    }

    $f.Add_Shown({
        try { [DwmDark]::Control($this.Controls['tree'].Handle) } catch {}
        try { Expand-ParaCaminho $this.Controls['tree'] ([string]$this.Controls['txtPath'].Tag) } catch {}
    })
    [void]$f.ShowDialog($form)
    $r = $f.Tag
    $f.Dispose()
    if ($r) { return [string]$r }
    return $null
}

function Start-DriversBackup {
    try {
        $pasta = Select-PastaDrivers 'Backup'
        if (-not $pasta) { Log "Backup de drivers cancelado: nenhuma pasta foi escolhida."; return }
        $esc = Show-DarkChoice 'Backup de drivers' ("Quais drivers deseja salvar?`r`n`r`nFULL Drivers: todos os drivers de terceiros instalados (backup completo).`r`n`r`nEssencial Drivers: somente os que estao em uso e funcionando (recomendado, backup menor).") @('FULL Drivers', 'Essencial Drivers', 'Cancelar') 1
        if ($esc -ne 0 -and $esc -ne 1) { Log "Backup de drivers cancelado."; return }
        $modoBkp = 'Completo'; $nomeModo = 'FULL'
        if ($esc -eq 1) { $modoBkp = 'Filtrado'; $nomeModo = 'Essencial' }
        Log ("Backup de drivers: destino = " + $pasta + " | modo = " + $nomeModo + " Drivers")
        Start-Task "Backup de Drivers" (Lote @(Passo 1 1 "Backup de Drivers" ("Backup-Drivers -Destino '" + $pasta.Replace("'", "''") + "' -Modo '" + $modoBkp + "'")))
    } catch { Log ("Nao foi possivel iniciar o backup de drivers: " + $_.Exception.Message) }
}

function Start-DriversRestore {
    try {
        $pasta = Select-PastaDrivers 'Restaurar'
        if (-not $pasta) { Log "Restauracao de drivers cancelada: nenhuma pasta foi escolhida."; return }
        Log ("Restauracao de drivers: origem escolhida = " + $pasta)
        Start-Task "Restaurar Drivers" (Lote @(Passo 1 1 "Restaurar Drivers" ("Restore-Drivers -Origem '" + $pasta.Replace("'", "''") + "'")))
    } catch { Log ("Nao foi possivel iniciar a restauracao de drivers: " + $_.Exception.Message) }
}

function Open-TabelaDeErros([int]$Destaque = 0) {
    try {
        $arq = Write-TabelaDeErros -Destaque $Destaque
        Start-Process notepad.exe -ArgumentList ('"' + $arq + '"')
    } catch { Log ("Nao foi possivel abrir a tabela de erros: " + $_.Exception.Message) }
}

function Initialize-LogErroClique {
    if ($global:LogClickPronto) { return }
    $global:LogClickPronto = $true
    # Duplo clique numa linha do log que tenha "ERRO <numero>" abre a tabela de erros no Bloco de Notas
    try {
        $logBox.Add_MouseDoubleClick({
            param($sender, $e)
            try {
                $idx = $logBox.GetCharIndexFromPosition($e.Location)
                $ln = $logBox.GetLineFromCharIndex($idx)
                $txt = [string]$logBox.Lines[$ln]
                if ($txt -match 'ERRO (\d+)') { Open-TabelaDeErros ([int]$Matches[1]) }
            } catch {}
        })
    } catch {}
}

function Invoke-FimWallpaper($t) {
    # Unica mensagem que aparece no log sobre o papel de parede
    if ($t.Erro -eq 0 -and $t.Ok -gt 0) { Log "Papel de parede aplicado."; return }
    $num = 24
    if ($t.UltimoErro -match 'ERRO (\d+)') { $num = [int]$matches[1] }
    $inf = $ErroCatalogo[$num]
    $nomeErro = ''
    if ($inf) { $nomeErro = " (" + $inf.Nome + ")" }
    Log ("Papel de parede não aplicado - ERRO " + $num + $nomeErro)
    if ($inf) { Log ("         -> Como resolver o ERRO " + $num + ": " + $inf.Acao + "  (duplo clique aqui abre a tabela de erros)") }
}

function Invoke-ChecagemInicial {
    try {
        Initialize-LogErroClique
        Invoke-RetomarFila
        Start-Task "Checagem previa" (Lote @((Passo 1 1 "Checagem previa" "Invoke-PreCheck" $true))) -Silencioso -SemPersistir
    } catch {}
}

function Start-DefenderRestoreWatcher {
    param([int[]]$Pids)
    try {
        $code = ''
        foreach ($n in 'Get-AssistDir', 'Restore-DefenderProtection', 'Unregister-DefenderSafetyTask') {
            $code += "function $n {`r`n" + (Get-Command $n -CommandType Function).ScriptBlock.ToString() + "`r`n}`r`n"
        }
        $code += "foreach (`$i in @(" + ($Pids -join ',') + ")) { try { Wait-Process -Id `$i -ErrorAction SilentlyContinue } catch {} }`r`n[void](Restore-DefenderProtection)`r`nUnregister-DefenderSafetyTask`r`n"
        $f = Join-Path (Get-AssistDir) 'restaurar_defender_apos_tarefas.ps1'
        [IO.File]::WriteAllText($f, $code, (New-Object System.Text.UTF8Encoding($true)))
        Start-Process powershell -ArgumentList ('-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $f + '"') -WindowStyle Hidden | Out-Null
    } catch {}
}

function Invoke-AoEncerrar {
    # Chamado quando a janela fecha: devolve o Defender e limpa a fila (retomada e so para interrupcoes)
    try {
        $vivos = @($global:tasks | Where-Object { -not $_.Proc.HasExited })
        Clear-Fila
        Unregister-RetomadaTask
        if ($vivos.Count -eq 0) { [void](Restore-DefenderProtection); Unregister-DefenderSafetyTask }
        else { Start-DefenderRestoreWatcher -Pids @($vivos | ForEach-Object { $_.Proc.Id }) }
    } catch {}
}

# ---------------------------------------------------------------------
# Tarefas
# ---------------------------------------------------------------------
$global:keepAwakeOn = $false
function Set-KeepAwake([bool]$Ligar) {
    # Enquanto houver tarefa rodando, o Windows nao suspende nem apaga a tela (mesmo que o plano de energia mande)
    try {
        if ($Ligar -eq $global:keepAwakeOn) { return }
        if (-not ('AssistPower.Nativo' -as [type])) {
            Add-Type -Namespace AssistPower -Name Nativo -MemberDefinition '[System.Runtime.InteropServices.DllImport("kernel32.dll")] public static extern uint SetThreadExecutionState(uint esFlags);' -ErrorAction Stop
        }
        # ES_CONTINUOUS (0x80000000) + ES_SYSTEM_REQUIRED (0x1) + ES_DISPLAY_REQUIRED (0x2)
        if ($Ligar) { [void][AssistPower.Nativo]::SetThreadExecutionState([uint32]2147483651) }
        else { [void][AssistPower.Nativo]::SetThreadExecutionState([uint32]2147483648) }
        $global:keepAwakeOn = $Ligar
    } catch {}
}

function Start-Task($titulo, $script, $total = 1, [switch]$Silencioso, [switch]$SemPersistir, [switch]$Mudo, [scriptblock]$AoFinalizar) {
    $taskId = [guid]::NewGuid().ToString('N')
    $out = Join-Path $env:TEMP ("inst_" + $taskId + ".txt")
    $worker = Join-Path $env:TEMP ("inst_" + $taskId + ".ps1")
    $escapedOut = $out.Replace("'", "''")
    $scriptOriginal = $script
    $helpFile = Join-Path $env:TEMP ("inst_" + $taskId + "_helpers.ps1")
    try { [IO.File]::WriteAllText($helpFile, $appInstallHelpers, (New-Object System.Text.UTF8Encoding($true))); $env:ASSIST_HELPERS_FILE = $helpFile } catch { $env:ASSIST_HELPERS_FILE = '' }
    $script = "& { " + $appInstallHelpers + "`r`n" + $script + " } *> '$escapedOut'; exit `$LASTEXITCODE"
    [IO.File]::WriteAllText($worker, $script, (New-Object System.Text.UTF8Encoding($true)))
    try {
        $p = Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -STA -File `"$worker`"" -WindowStyle Hidden -PassThru -ErrorAction Stop
    } catch {
        Remove-Item -LiteralPath $worker -Force -ErrorAction SilentlyContinue
        throw
    }
    $idFila = $null
    if (-not $SemPersistir) { $idFila = $taskId }
    [void]$global:tasks.Add(@{ Nome = $titulo; Proc = $p; Out = $out; Worker = $worker; Lido = 0; Ok = 0; Ja = 0; Erro = 0; Teste = 0; Inicio = (Get-Date); Id = $idFila; Silencioso = [bool]($Silencioso -or $Mudo); Mudo = [bool]$Mudo; AoFinalizar = $AoFinalizar; UltimoErro = "" })
    if (-not $SemPersistir) { Save-FilaItem $taskId $titulo $scriptOriginal $total }

    if ($Silencioso -or $Mudo) { if (-not $Mudo) { Log "=== Iniciando: $titulo ===" }; return }

    $global:totalEtapas = $total
    $global:etapaAtual = 0
    $progressBarFill.BackColor = $UI.BarStart
    if ($progressPulse) { $progressPulse.Visible = $true }

    if ($total -gt 1) {
        $global:isBatchTask = $true
        $global:progressMax = $total
        $global:progressVal = 0.2
        $global:progressTarget = 0.8
        Update-CustomProgress 0.2
        $lblStatus.Text = "Instalando lote: $titulo (0/$total)..."
        $lblStatus.ForeColor = $UI.StatusBatch
    } else {
        $global:isBatchTask = $false
        $global:progressMax = 100
        $global:progressVal = 15
        $global:progressTarget = 92
        Update-CustomProgress 15
        $qtdFila = @($global:tasks | Where-Object { -not $_.Silencioso }).Count
        $lblStatus.Text = if ($qtdFila -gt 1) { "Instalando: $titulo (Fila: $qtdFila tarefas)..." } else { "Instalando: $titulo..." }
        $lblStatus.ForeColor = $UI.StatusSingle
    }
    Log "=== Iniciando: $titulo ==="
}

function Add-RelItem($t, $status, $item, $detalhe) {
    if ($t.Silencioso) { return }
    [void]$global:RelItens.Add([pscustomobject]@{ Hora = (Get-Date -Format 'HH:mm:ss'); Tarefa = $t.Nome; Status = $status; Item = $item; Detalhe = $detalhe })
}

function Ler-Novas($t) {
    if (-not (Test-Path -LiteralPath $t.Out)) { return }
    $linhas = @(Get-Content -LiteralPath $t.Out -ErrorAction SilentlyContinue)
    for ($k = $t.Lido; $k -lt $linhas.Count; $k++) {
        $l = "$($linhas[$k])".Trim()
        if ($l -match '^##AGORA \[(\d+)/(\d+)\] (.+)$') {
            if (-not $t.Silencioso) {
                Log ("  > Instalando agora: " + $matches[3] + " (" + $matches[1] + "/" + $matches[2] + ")")
                $lblStatus.Text = "Instalando agora: " + $matches[3] + " (" + $matches[1] + "/" + $matches[2] + ")"
                $atual = [double]$matches[1]; $totalEtapas = [double]$matches[2]
                if ($totalEtapas -gt 1) {
                    $global:progressMax = $totalEtapas
                    $baseVal = [Math]::Max(0.2, $atual - 0.85)
                    if ($baseVal -gt $global:progressVal) { $global:progressVal = $baseVal }
                    $global:progressTarget = [Math]::Min($totalEtapas - 0.08, $atual - 0.05)
                    Update-CustomProgress $global:progressVal
                }
            }
        }
        elseif ($l -match '^##OK (.+)$') {
            $t.Ok++; Add-RelItem $t 'OK' $matches[1] ''
            if ($t.Mudo) { } elseif ($t.Silencioso) { Log ("  [OK]   " + $matches[1]) } else { Log ("  [OK]   " + $matches[1] + " instalado") }
        }
        elseif ($l -match '^##JA (.+)$') { $t.Ja++; Add-RelItem $t 'JA' $matches[1] 'ja estava instalado'; Log ("  [JA]   " + $matches[1] + " ja estava instalado") }
        elseif ($l -match '^##TESTE (.+)$') { $t.Teste++; Add-RelItem $t 'TESTE' $matches[1] 'simulado, nada foi instalado'; Log ("  [TESTE] " + $matches[1] + " (simulado, nada foi instalado)") }
        elseif ($l -match '^##ERRO (.+)$') {
            $t.Erro++
            $txt = $matches[1]; $item = $txt; $det = ''
            if ($txt -match '^(.*?) \| (ERRO \d+ .*)$') { $item = $matches[1]; $det = $matches[2] }
            Add-RelItem $t 'ERRO' $item $det
            $t.UltimoErro = $txt
            if (-not $t.Mudo) {
                Log ("  [ERRO] " + $txt)
                if ($txt -match 'ERRO (\d+)') {
                    $numErro = [int]$matches[1]
                    $infErro = $ErroCatalogo[$numErro]
                    if ($infErro) { Log ("         -> Como resolver o ERRO " + $numErro + ": " + $infErro.Acao + "  (duplo clique aqui abre a tabela de erros)") }
                }
            }
        }
        elseif ($l -match '^##INFO (.+)$') { if (-not $t.Mudo) { Log ("         " + $matches[1]) } }
    }
    $t.Lido = $linhas.Count
}

# ---------------------------------------------------------------------
# Relatorio final (HTML) - so e gerado se a caixa "Gerar relatorio" estiver marcada
# ---------------------------------------------------------------------
function New-Relatorio {
    param([string]$Duracao)
    $enc = { param($x) [System.Net.WebUtility]::HtmlEncode([string]$x) }
    $agora = Get-Date
    $pc = $env:COMPUTERNAME
    $so = ''; $cpu = ''; $ram = ''; $gpu = ''; $discos = @()
    try { $o = Get-CimInstance Win32_OperatingSystem; $so = "$($o.Caption) (build $($o.BuildNumber))" } catch {}
    try { $cpu = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name.Trim() } catch {}
    try { $ram = ("{0} GB" -f [Math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)) } catch {}
    try { $gpu = (@(Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name }) -join ' | ') } catch {}
    try { $discos = @(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object { "{0} - {1} GB livres de {2} GB" -f $_.DeviceID, [Math]::Round($_.FreeSpace / 1GB), [Math]::Round($_.Size / 1GB) }) } catch {}

    $itens = @($global:RelItens)
    $nOk = @($itens | Where-Object { $_.Status -eq 'OK' }).Count
    $nJa = @($itens | Where-Object { $_.Status -eq 'JA' }).Count
    $nEr = @($itens | Where-Object { $_.Status -eq 'ERRO' }).Count
    $nTe = @($itens | Where-Object { $_.Status -eq 'TESTE' }).Count

    $h = New-Object System.Text.StringBuilder
    [void]$h.AppendLine('<!DOCTYPE html><html lang="pt-BR"><head><meta charset="utf-8"><title>Relatorio - ' + (& $enc $pc) + '</title>')
    [void]$h.AppendLine('<style>body{font-family:Segoe UI,Arial,sans-serif;margin:32px;color:#1d2330;background:#f5f7fb}h1{margin:0 0 4px}h2{margin-top:28px}table{border-collapse:collapse;width:100%;background:#fff}th,td{border:1px solid #d9dfeb;padding:7px 10px;text-align:left;font-size:14px}th{background:#e8edf7}.ok{color:#0a7a3d;font-weight:600}.ja{color:#555}.erro{color:#c0182b;font-weight:600}.teste{color:#8a5a00;font-weight:600}.box{background:#fff;border:1px solid #d9dfeb;padding:12px 16px}</style></head><body>')
    [void]$h.AppendLine('<h1>Relatorio de formatacao</h1>')
    [void]$h.AppendLine('<div>' + (& $enc ("{0:dd/MM/yyyy HH:mm}" -f $agora)) + ' &middot; Assistente de Formatacao ' + (& $enc $VersaoAtual) + '</div>')
    [void]$h.AppendLine('<h2>Computador</h2><div class="box">')
    [void]$h.AppendLine('<b>Nome:</b> ' + (& $enc $pc) + '<br><b>Windows:</b> ' + (& $enc $so) + '<br><b>Processador:</b> ' + (& $enc $cpu) + '<br><b>Memoria:</b> ' + (& $enc $ram) + '<br><b>Video:</b> ' + (& $enc $gpu))
    foreach ($d in $discos) { [void]$h.AppendLine('<br><b>Disco:</b> ' + (& $enc $d)) }
    [void]$h.AppendLine('</div>')
    [void]$h.AppendLine('<h2>Resumo</h2><div class="box">Instalados: <b class="ok">' + $nOk + '</b> &middot; Ja estavam: <b>' + $nJa + '</b> &middot; Erros: <b class="erro">' + $nEr + '</b>')
    if ($nTe -gt 0) { [void]$h.AppendLine(' &middot; Simulados (modo teste): <b class="teste">' + $nTe + '</b>') }
    [void]$h.AppendLine(' &middot; Tempo da ultima tarefa: ' + (& $enc $Duracao) + '</div>')
    [void]$h.AppendLine('<h2>Detalhes</h2><table><tr><th>Hora</th><th>Tarefa</th><th>Item</th><th>Resultado</th><th>Detalhe</th></tr>')
    foreach ($i in $itens) {
        $cls = $i.Status.ToLower()
        [void]$h.AppendLine('<tr><td>' + (& $enc $i.Hora) + '</td><td>' + (& $enc $i.Tarefa) + '</td><td>' + (& $enc $i.Item) + '</td><td class="' + $cls + '">' + (& $enc $i.Status) + '</td><td>' + (& $enc $i.Detalhe) + '</td></tr>')
    }
    [void]$h.AppendLine('</table>')
    $codigos = @()
    foreach ($i in $itens) { if ($i.Status -eq 'ERRO' -and $i.Detalhe -match 'ERRO (\d+)') { $codigos += [int]$Matches[1] } }
    $codigos = @($codigos | Sort-Object -Unique)
    if ($codigos.Count -gt 0) {
        [void]$h.AppendLine('<h2>O que fazer com os erros</h2><table><tr><th>Codigo</th><th>Problema</th><th>O que fazer</th></tr>')
        foreach ($c in $codigos) {
            $inf = $ErroCatalogo[$c]
            if ($inf) { [void]$h.AppendLine('<tr><td>ERRO ' + $c + '</td><td>' + (& $enc $inf.Desc) + '</td><td>' + (& $enc $inf.Acao) + '</td></tr>') }
        }
        [void]$h.AppendLine('</table>')
    }
    [void]$h.AppendLine('</body></html>')

    $nome = ("Relatorio_{0}_{1:yyyyMMdd_HHmm}.html" -f $pc, $agora)
    $bom = New-Object System.Text.UTF8Encoding($true)
    $arq = Join-Path (Split-Path -Parent $env:INSTALLER_FILE) $nome
    try { [IO.File]::WriteAllText($arq, $h.ToString(), $bom) }
    catch {
        $arq = Join-Path ([Environment]::GetFolderPath('Desktop')) $nome
        [IO.File]::WriteAllText($arq, $h.ToString(), $bom)
    }
    return $arq
}

# ---------------------------------------------------------------------
# Fim da fila: status, relatorio, e reiniciar / desligar / sair
# ---------------------------------------------------------------------
function Invoke-AoConcluir($t, $durStr) {
    $global:progressTarget = $global:progressMax
    Update-CustomProgress $global:progressMax
    if ($progressPulse) { $progressPulse.Visible = $false }
    if ($t.Erro -gt 0) {
        $lblStatus.Text = "Concluido com erros ($durStr) - veja o log"
        $lblStatus.ForeColor = $UI.StatusErr
        $progressBarFill.BackColor = $UI.BarErr
    } elseif ($t.Teste -gt 0) {
        $lblStatus.Text = "Teste concluido em $durStr - nada foi instalado"
        $lblStatus.ForeColor = $UI.StatusOk
        $progressBarFill.BackColor = $UI.BarOk
    } else {
        $lblStatus.Text = "Concluido com sucesso em $durStr!"
        $lblStatus.ForeColor = $UI.StatusOk
        $progressBarFill.BackColor = $UI.BarOk
    }

    $relArq = $null
    if ($chkRelatorio -and $chkRelatorio.Checked) {
        try { $relArq = New-Relatorio -Duracao $durStr; Log ("Relatorio salvo em: " + $relArq) }
        catch { Log ("Nao foi possivel gerar o relatorio: " + $_.Exception.Message) }
    }

    if ($chkReiniciar.Checked) {
        Log "Reiniciar ao concluir marcado: o computador vai reiniciar em 60 segundos..."
        [void](Restore-DefenderProtection); Unregister-DefenderSafetyTask
        $voltar = [bool]($global:chkVoltar -and $global:chkVoltar.Checked)
        if ($voltar) { [void](Register-ReaberturaTask); Log "Voltar apos reiniciar marcado: o programa vai abrir sozinho depois do reinicio." }
        shutdown.exe /r /t 60 /c "Assistente de Formatacao: tarefas concluidas. Reiniciando em 60 segundos." | Out-Null
        $resp = [System.Windows.Forms.MessageBox]::Show("Todas as tarefas terminaram.`n`nO computador vai reiniciar em 60 segundos.`n`nOK = Reiniciar agora`nCancelar = NAO reiniciar", "Reiniciar o computador", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($resp -eq [System.Windows.Forms.DialogResult]::Cancel) { shutdown.exe /a | Out-Null; if ($voltar) { Unregister-ReaberturaTask }; Log "Reinicio cancelado pelo usuario." }
        else { shutdown.exe /a | Out-Null; shutdown.exe /r /t 0 | Out-Null; $form.Close() }
    }
    if ($chkDesligar.Checked) {
        Log "Desligar ao concluir marcado: o computador vai desligar em 60 segundos..."
        [void](Restore-DefenderProtection); Unregister-DefenderSafetyTask
        shutdown.exe /s /t 60 /c "Assistente de Formatacao: tarefas concluidas. Desligando em 60 segundos." | Out-Null
        $resp = [System.Windows.Forms.MessageBox]::Show("Todas as tarefas terminaram.`n`nO computador vai desligar em 60 segundos.`n`nOK = Desligar agora`nCancelar = NAO desligar", "Desligar o computador", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($resp -eq [System.Windows.Forms.DialogResult]::Cancel) { shutdown.exe /a | Out-Null; Log "Desligamento cancelado pelo usuario." }
        else { shutdown.exe /a | Out-Null; shutdown.exe /s /t 0 | Out-Null; $form.Close() }
    }
    if ($chkSair.Checked) { Log "Sair ao concluir marcado: fechando a ferramenta..."; $form.Close() }
    elseif ($relArq -and -not $chkReiniciar.Checked -and -not $chkDesligar.Checked) { try { Start-Process $relArq } catch {} }
}

function Invoke-TickTarefas {
    try {
        $global:tickN++
        $appElapsed = Format-ElapsedDuration ((Get-Date) - $global:appStartTime)
        $ativas = @($global:tasks | Where-Object { -not $_.Silencioso })
        if ($ativas.Count -gt 0) {
            $curElapsed = Format-ElapsedDuration ((Get-Date) - $ativas[0].Inicio)
            $lblRuntime.Text = "Tempo: Tarefa $curElapsed | Total $appElapsed"
        } elseif ($global:lastTaskDuration) {
            $lblRuntime.Text = "Tempo: Tarefa $($global:lastTaskDuration) | Total $appElapsed"
        } else {
            $lblRuntime.Text = "Tempo: Tarefa 00m 00s | Total $appElapsed"
        }
        if ((-not $netTimer) -and (($global:tickN % 5) -eq 0)) { Update-NetworkStatus }
        Set-KeepAwake ($global:tasks.Count -gt 0)
        if ($global:tasks.Count -eq 0) { return }

        if ($ativas.Count -gt 0 -and $global:progressVal -lt $global:progressTarget) {
            $step = [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.06)
            Update-CustomProgress ([Math]::Min($global:progressTarget, $global:progressVal + $step))
        }

        foreach ($t in @($global:tasks)) {
            Ler-Novas $t
            if ($t.Proc.HasExited) {
                Start-Sleep -Milliseconds 150; Ler-Novas $t
                $durStr = Format-ElapsedDuration ((Get-Date) - $t.Inicio)
                if (-not $t.Silencioso) { $global:lastTaskDuration = $durStr }
                $sim = ''
                if ($t.Teste -gt 0) { $sim = " | simulados: " + $t.Teste }
                if (-not $t.Mudo) { Log ("=== Fim: " + $t.Nome + " (" + $durStr + ") | instalados: " + $t.Ok + " | ja tinha: " + $t.Ja + " | erros: " + $t.Erro + $sim + " ===") }
                Remove-Item -LiteralPath $t.Worker -Force -ErrorAction SilentlyContinue
                Remove-Item -LiteralPath ($t.Worker -replace '\.ps1$', '_helpers.ps1') -Force -ErrorAction SilentlyContinue
                $global:tasks.Remove($t)
                if ($t.Id) { Remove-FilaItem $t.Id }
                if ($t.AoFinalizar) { try { & $t.AoFinalizar $t } catch {} }
                if ($t.Silencioso) { continue }
                $restantes = @($global:tasks | Where-Object { -not $_.Silencioso })
                if ($restantes.Count -gt 0) {
                    $lblStatus.Text = "Em andamento: " + $restantes[0].Nome + " (" + $restantes.Count + " na fila)"
                } else {
                    Invoke-AoConcluir $t $durStr
                }
            }
        }
    } catch {
        try { Add-Content -Path (Join-Path $env:TEMP 'assistente_erros.log') -Value ("{0:yyyy-MM-dd HH:mm:ss}  tick: {1}" -f (Get-Date), $_.Exception.Message) } catch {}
    }
}

# =====================================================================
# AVISO INICIAL (nao bloqueia nada, so avisa antes da tela principal)
#  - Windows antigo: sem suporte ao WinGet (abaixo da build 17763 = Windows 10 1809)
#  - Reinicio pendente: o Windows precisa reiniciar antes de instalar programas
# Os dois avisos aparecem juntos na mesma janela vermelha quando ocorrem ao mesmo tempo.
# Aparece sempre que o programa abre. Vale para todos os modos.
# =====================================================================
function Register-ReaberturaTask {
    # Agenda UMA reabertura do programa no proximo logon (mesmo modo de tela, como administrador)
    try {
        # Se ja existe tarefa interrompida na fila, a retomada ('AssistenteRetomar') ja reabre o programa: nao duplica
        $jaRetoma = $null
        try { $jaRetoma = Get-ScheduledTask -TaskName 'AssistenteRetomar' -ErrorAction SilentlyContinue } catch {}
        if ($jaRetoma) { return $true }
        [IO.File]::WriteAllText((Join-Path (Get-AssistDir) 'modo.txt'), "$ModoExecucao", (New-Object System.Text.UTF8Encoding($false)))
        $usr = "$env:USERDOMAIN\$env:USERNAME"
        $act = New-ScheduledTaskAction -Execute 'cmd.exe' -Argument ('/c ""' + $env:INSTALLER_FILE + '" /REABRIR"')
        $trg = New-ScheduledTaskTrigger -AtLogOn -User $usr
        try { $trg.Delay = 'PT20S' } catch {}
        $pri = New-ScheduledTaskPrincipal -UserId $usr -LogonType Interactive -RunLevel Highest
        Register-ScheduledTask -TaskName 'AssistenteReabrir' -Action $act -Trigger $trg -Principal $pri -Force | Out-Null
        return $true
    } catch { return $false }
}

function Unregister-ReaberturaTask {
    try { Unregister-ScheduledTask -TaskName 'AssistenteReabrir' -Confirm:$false -ErrorAction SilentlyContinue } catch {}
}

function Show-ContagemReinicio([bool]$Reabrir = $true) {
    # Reinicia em 15 s; o cliente pode cancelar durante a contagem
    if ($Reabrir) { [void](Register-ReaberturaTask) }
    try {
        shutdown.exe /r /t 15 /c "Assistente de Formatação: reiniciando o computador em 15 segundos." | Out-Null
    } catch { Unregister-ReaberturaTask; return }
    $est = @{ n = 15 }
    $c = New-Object System.Windows.Forms.Form
    $c.Text = 'Reiniciando o computador'
    $c.StartPosition = 'CenterScreen'
    $c.FormBorderStyle = 'FixedDialog'
    $c.MaximizeBox = $false; $c.MinimizeBox = $false; $c.ControlBox = $false
    $c.TopMost = $true
    $c.ClientSize = New-Object System.Drawing.Size(420, 170)
    $c.BackColor = [System.Drawing.Color]::White
    $c.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $lbl = New-Object System.Windows.Forms.Label
    $lbl.Text = 'O computador vai reiniciar em 15 segundos.'
    $lbl.Font = New-Object System.Drawing.Font('Segoe UI', 12, [System.Drawing.FontStyle]::Bold)
    $lbl.ForeColor = [System.Drawing.Color]::FromArgb(200, 25, 25)
    $lbl.TextAlign = 'MiddleCenter'
    $lbl.Location = New-Object System.Drawing.Point(10, 22); $lbl.Size = New-Object System.Drawing.Size(400, 60)
    $btnC = New-Object System.Windows.Forms.Button
    $btnC.Text = 'Cancelar'
    $btnC.Size = New-Object System.Drawing.Size(140, 38)
    $btnC.Location = New-Object System.Drawing.Point(140, 105)
    $btnC.DialogResult = [System.Windows.Forms.DialogResult]::Cancel
    $c.CancelButton = $btnC
    $tm = New-Object System.Windows.Forms.Timer
    $tm.Interval = 1000
    $tm.Add_Tick({
        $est.n = $est.n - 1
        if ($est.n -le 0) { $tm.Stop(); $c.Close() }
        else { $lbl.Text = "O computador vai reiniciar em $($est.n) segundos." }
    }.GetNewClosure())
    $c.Controls.Add($btnC); $c.Controls.Add($lbl)
    $c.Add_Shown({ $tm.Start() }.GetNewClosure())
    $r = $c.ShowDialog()
    $tm.Stop(); $tm.Dispose(); $c.Dispose()
    if ($r -eq [System.Windows.Forms.DialogResult]::Cancel) { try { shutdown.exe /a | Out-Null } catch {}; Unregister-ReaberturaTask }
}

# Versoes proprias para o aviso inicial: Test-OsWinget e Test-RebootPending ficam nos helpers
# que so os processos de instalacao carregam, entao o processo principal nao as enxerga.
function Test-OsSuportaWinGetAviso {
    $b = 0
    if ($env:WIN_BUILD) { [void][int]::TryParse($env:WIN_BUILD, [ref]$b) }
    if ($b -eq 0) { try { $b = [int][Environment]::OSVersion.Version.Build } catch {} }
    return ($b -ge 17763)   # WinGet exige Windows 10 1809 (build 17763) ou superior
}

function Test-ReinicioPendenteAviso {
    foreach ($k in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending', 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired')) {
        if (Test-Path -LiteralPath $k) { return $true }
    }
    try {
        $v = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager' -Name PendingFileRenameOperations -ErrorAction Stop).PendingFileRenameOperations
        if ($v) { return $true }
    } catch {}
    return $false
}

function Show-AvisoInicial {
    try {
        Unregister-ReaberturaTask   # a reabertura automatica vale uma vez so
        $antigo = -not (Test-OsSuportaWinGetAviso)
        $reinicio = $false
        try { $reinicio = [bool](Test-ReinicioPendenteAviso) } catch {}
        if (-not $antigo -and -not $reinicio) { return }
        if ($env:ASSIST_RESUME -eq '1') { return }   # retomada apos reiniciar: nao interrompe a automacao

        Add-Type -AssemblyName System.Windows.Forms -ErrorAction SilentlyContinue
        Add-Type -AssemblyName System.Drawing -ErrorAction SilentlyContinue

        $b = 0
        if ($env:WIN_BUILD) { [void][int]::TryParse($env:WIN_BUILD, [ref]$b) }
        if ($b -eq 0) { try { $b = [int][Environment]::OSVersion.Version.Build } catch {} }
        $versoes = @{ 10240 = '1507'; 10586 = '1511'; 14393 = '1607'; 15063 = '1703'; 16299 = '1709'; 17134 = '1803' }
        $nomeWin = if ($env:WIN_NOME) { $env:WIN_NOME } else { 'Windows 10' }
        $verTxt = "$nomeWin (build $b)"
        if ($versoes.ContainsKey($b)) { $verTxt = "$nomeWin versão $($versoes[$b]) (build $b)" }

        $vermelho = [System.Drawing.Color]::FromArgb(200, 25, 25)
        $warn = [string][char]0x26A0
        if ($antigo -and $reinicio) { $titulo = "$warn  ATENÇÃO: 2 AVISOS IMPORTANTES" }
        elseif ($antigo) { $titulo = "$warn  ATENÇÃO: WINDOWS DESATUALIZADO" }
        else { $titulo = "$warn  REINICIE O COMPUTADOR" }

        $secoes = @()
        if ($antigo) {
            $secoes += @{ T = "Windows desatualizado  -  $verTxt"; H = 112
                B = "Este Windows é antigo demais para instalar os programas automaticamente (o WinGet precisa do Windows 10 versão 1809 ou mais novo). A instalação de pacotes pode dar erro.`r`nATUALIZE O WINDOWS PRIMEIRO (Windows Update) e abra este programa de novo." }
        }
        if ($reinicio) {
            $pergunta = if ($antigo) { 'Reinicie o computador também.' } else { 'Deseja reiniciar agora?' }
            $secoes += @{ T = 'Reinício pendente'; H = 78
                B = "O Windows está com um reinício pendente. Isso pode fazer as instalações falharem. Reinicie o computador antes de continuar.`r`n$pergunta" }
        }
        $corpoH = 16
        foreach ($s in $secoes) { $corpoH += 26 + $s.H + 8 }
        $altura = 74 + $corpoH + 74

        $f = New-Object System.Windows.Forms.Form
        $f.Text = 'Assistente de Formatação - Aviso'
        $f.StartPosition = 'CenterScreen'
        $f.FormBorderStyle = 'FixedDialog'
        $f.MaximizeBox = $false; $f.MinimizeBox = $false
        $f.TopMost = $true
        $f.ShowInTaskbar = $true
        $f.ClientSize = New-Object System.Drawing.Size(520, $altura)
        $f.BackColor = [System.Drawing.Color]::White
        $f.Font = New-Object System.Drawing.Font('Segoe UI', 10)

        $topo = New-Object System.Windows.Forms.Panel
        $topo.Dock = 'Top'; $topo.Height = 74
        $topo.BackColor = $vermelho
        $lblTopo = New-Object System.Windows.Forms.Label
        $lblTopo.Text = $titulo
        $lblTopo.ForeColor = [System.Drawing.Color]::White
        $lblTopo.Font = New-Object System.Drawing.Font('Segoe UI', 14, [System.Drawing.FontStyle]::Bold)
        $lblTopo.AutoSize = $false; $lblTopo.Dock = 'Fill'
        $lblTopo.TextAlign = 'MiddleCenter'
        $topo.Controls.Add($lblTopo)
        $f.Controls.Add($topo)

        $y = 74 + 16
        foreach ($s in $secoes) {
            $lt = New-Object System.Windows.Forms.Label
            $lt.Text = $s.T
            $lt.ForeColor = [System.Drawing.Color]::FromArgb(180, 20, 20)
            $lt.Font = New-Object System.Drawing.Font('Segoe UI', 10.5, [System.Drawing.FontStyle]::Bold)
            $lt.Location = New-Object System.Drawing.Point(24, $y); $lt.Size = New-Object System.Drawing.Size(472, 24)
            $lb = New-Object System.Windows.Forms.Label
            $lb.Text = $s.B
            $lb.ForeColor = [System.Drawing.Color]::FromArgb(40, 40, 40)
            $lb.Location = New-Object System.Drawing.Point(24, ($y + 26)); $lb.Size = New-Object System.Drawing.Size(472, $s.H)
            $f.Controls.Add($lt); $f.Controls.Add($lb)
            $y += 26 + $s.H + 8
        }

        $yBtn = $altura - 56
        if ($reinicio) {
            $btnR = New-Object System.Windows.Forms.Button
            $btnR.Text = 'Reiniciar agora'
            $btnR.Size = New-Object System.Drawing.Size(170, 38)
            $btnR.Location = New-Object System.Drawing.Point(80, $yBtn)
            $btnR.BackColor = $vermelho; $btnR.ForeColor = [System.Drawing.Color]::White
            $btnR.FlatStyle = 'Flat'; $btnR.FlatAppearance.BorderSize = 0
            $btnR.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
            $btnR.DialogResult = [System.Windows.Forms.DialogResult]::Yes
            $btnN = New-Object System.Windows.Forms.Button
            $btnN.Text = 'Agora não'
            $btnN.Size = New-Object System.Drawing.Size(170, 38)
            $btnN.Location = New-Object System.Drawing.Point(270, $yBtn)
            $btnN.DialogResult = [System.Windows.Forms.DialogResult]::No
            $f.AcceptButton = $btnN; $f.CancelButton = $btnN
            $f.Controls.Add($btnR); $f.Controls.Add($btnN)
        } else {
            $btn = New-Object System.Windows.Forms.Button
            $btn.Text = 'Entendi'
            $btn.Size = New-Object System.Drawing.Size(140, 38)
            $btn.Location = New-Object System.Drawing.Point(190, $yBtn)
            $btn.BackColor = $vermelho; $btn.ForeColor = [System.Drawing.Color]::White
            $btn.FlatStyle = 'Flat'; $btn.FlatAppearance.BorderSize = 0
            $btn.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
            $btn.DialogResult = [System.Windows.Forms.DialogResult]::OK
            $f.AcceptButton = $btn
            $f.Controls.Add($btn)
        }

        $res = $f.ShowDialog()
        $f.Dispose()
        if ($reinicio -and $res -eq [System.Windows.Forms.DialogResult]::Yes) { Show-ContagemReinicio $true }   # reiniciar pelo aviso sempre traz o programa de volta
    } catch {
        try { Add-Content -Path (Join-Path $env:TEMP 'assistente_erros.log') -Value ("{0:yyyy-MM-dd HH:mm:ss}  aviso inicial: {1}" -f (Get-Date), $_.Exception.Message) } catch {}
    }
}
Show-AvisoInicial

function Reflow-Lojas {
    # Depois de acrescentar lojas na grade: empurra para baixo o que ficava abaixo dela
    # e aumenta o espaco (janela maior ou barra de rolagem) se precisar.
    param($Checks, [int]$QuantidadeAntiga = 6)
    try {
        $checks = @($Checks | Where-Object { $_ })
        if ($checks.Count -le $QuantidadeAntiga) { return }
        $par = $checks[0].Parent
        if (-not $par) { return }
        $tops = @($checks | ForEach-Object { $_.Top } | Sort-Object -Unique)
        if ($tops.Count -lt 2) { return }
        $pitch = $tops[1] - $tops[0]
        $cols = @($checks | Where-Object { $_.Top -eq $tops[0] }).Count
        if ($cols -lt 1) { $cols = 1 }
        $rowsOld = [int][Math]::Ceiling($QuantidadeAntiga / $cols)
        $rowsNew = [int][Math]::Ceiling($checks.Count / $cols)
        $delta = ($rowsNew - $rowsOld) * $pitch
        if ($delta -le 0) { return }
        $limite = $tops[0] + ($rowsOld * $pitch) - 2   # onde terminava a grade antiga
        foreach ($o in @($par.Controls)) {
            if ($checks -contains $o) { continue }
            if ($o.Top -ge $limite) { $o.Top = $o.Top + $delta }
        }
        $maxB = 0
        foreach ($o in $par.Controls) { if ($o.Bottom -gt $maxB) { $maxB = $o.Bottom } }
        if ($par -is [System.Windows.Forms.Form]) {
            $novaAlt = [Math]::Max(($par.ClientSize.Height + $delta), ($maxB + 12))
            $par.ClientSize = New-Object System.Drawing.Size($par.ClientSize.Width, $novaAlt)
        } elseif ($maxB -gt $par.ClientSize.Height) {
            $par.AutoScroll = $true
        }
    } catch {}
}

function Add-ChkVoltar {
    # Caixa "Voltar após reiniciar", ao lado de Reiniciar/Desligar/Sair.
    # Marcada: ao concluir as tarefas o PC reinicia e o programa abre sozinho de novo (mesmo modo de tela).
    try {
        if (-not $chkReiniciar -or -not $chkReiniciar.Parent) { return }
        $par = $chkReiniciar.Parent
        if ($par -is [System.Windows.Forms.TableLayoutPanel]) { return }
        $chk = New-Object System.Windows.Forms.CheckBox
        $chk.Text = 'Voltar após reiniciar'
        $chk.AutoSize = $true
        $chk.Font = $chkReiniciar.Font
        $chk.ForeColor = $chkReiniciar.ForeColor
        $chk.BackColor = $chkReiniciar.BackColor
        $chk.FlatStyle = $chkReiniciar.FlatStyle
        $chk.Cursor = [System.Windows.Forms.Cursors]::Hand
        $w = $chk.PreferredSize.Width; $h = $chk.PreferredSize.Height
        if ($par -is [System.Windows.Forms.FlowLayoutPanel]) {
            $par.Controls.Add($chk)
        } else {
            $irmaos = @($chkReiniciar, $chkDesligar, $chkSair) | Where-Object { $_ -and $_.Parent -eq $par }
            $maxR = 0; $maxB = 0
            foreach ($c in $irmaos) {
                $r = $c.Left + $c.PreferredSize.Width; if ($r -gt $maxR) { $maxR = $r }
                $b = $c.Top + $c.PreferredSize.Height; if ($b -gt $maxB) { $maxB = $b }
            }
            $tentativas = @(
                @{ X = ($maxR + 14); Y = $chkReiniciar.Top },
                @{ X = $chkReiniciar.Left; Y = ($maxB + 2) }
            )
            $pos = $null
            foreach ($t in $tentativas) {
                if (($t.X + $w + 6) -gt $par.ClientSize.Width) { continue }
                if (($t.Y + $h) -gt $par.ClientSize.Height) { continue }
                $cand = New-Object System.Drawing.Rectangle($t.X, $t.Y, $w, $h)
                $livre = $true
                foreach ($o in $par.Controls) { if ($o.Visible -and $o.Bounds.IntersectsWith($cand)) { $livre = $false; break } }
                if ($livre) { $pos = $t; break }
            }
            if (-not $pos) { return }   # sem espaco nesta tela: a opcao fica desligada
            $chk.Location = New-Object System.Drawing.Point($pos.X, $pos.Y)
            $par.Controls.Add($chk)
        }
        $chk.BringToFront()
        $global:chkVoltar = $chk
        $cr = $chkReiniciar; $cv = $chk
        $cv.Add_CheckedChanged({ if ($cv.Checked) { $cr.Checked = $true } }.GetNewClosure())
        $cr.Add_CheckedChanged({ if (-not $cr.Checked) { $cv.Checked = $false } }.GetNewClosure())
    } catch {}
}

if ($ModoExecucao -eq 'GUI') {
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $global:tasks = New-Object System.Collections.ArrayList
    $global:totalEtapas = 0
    $global:etapaAtual = 0
    $global:isBatchTask = $false
    $global:appStartTime = Get-Date
    $global:lastTaskDuration = ""

    $splash = New-Object System.Windows.Forms.Form
    $splash.ClientSize = New-Object System.Drawing.Size(460, 220)
    $splash.StartPosition = "CenterScreen"
    $splash.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $splash.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 28)
    $splash.Opacity = 0.0

    $splashPanel = New-Object System.Windows.Forms.Panel
    $splashPanel.Dock = "Fill"
    $splashPanel.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 28)
    $splash.Controls.Add($splashPanel)

    $lblSplashTitle = New-Object System.Windows.Forms.Label
    $lblSplashTitle.Text = "ASSISTENTE DE FORMATAÇÃO PRO"
    $lblSplashTitle.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
    $lblSplashTitle.ForeColor = [System.Drawing.Color]::FromArgb(0, 180, 255)
    $lblSplashTitle.AutoSize = $true
    $lblSplashTitle.Location = New-Object System.Drawing.Point(65, 45)
    $splashPanel.Controls.Add($lblSplashTitle)

    $lblSplashSub = New-Object System.Windows.Forms.Label
    $lblSplashSub.Text = "Desenvolvido por: Elson (Criatividade E Tudo)"
    $lblSplashSub.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblSplashSub.ForeColor = [System.Drawing.Color]::FromArgb(220, 228, 240)
    $lblSplashSub.AutoSize = $true
    $lblSplashSub.Location = New-Object System.Drawing.Point(85, 85)
    $splashPanel.Controls.Add($lblSplashSub)

    $lblSplashVer = New-Object System.Windows.Forms.Label
    $lblSplashVer.Text = "Versão $VersaoAtual - Inicializando Ambiente..."
    $lblSplashVer.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblSplashVer.ForeColor = [System.Drawing.Color]::FromArgb(165, 180, 200)
    $lblSplashVer.AutoSize = $true
    $lblSplashVer.Location = New-Object System.Drawing.Point(130, 125)
    $splashPanel.Controls.Add($lblSplashVer)

    $splashBarBg = New-Object System.Windows.Forms.Panel
    $splashBarBg.Location = New-Object System.Drawing.Point(50, 170)
    $splashBarBg.Size = New-Object System.Drawing.Size(360, 4)
    $splashBarBg.BackColor = [System.Drawing.Color]::FromArgb(35, 40, 50)
    $splashPanel.Controls.Add($splashBarBg)

    $splashBarFill = New-Object System.Windows.Forms.Panel
    $splashBarFill.Location = New-Object System.Drawing.Point(0, 0)
    $splashBarFill.Size = New-Object System.Drawing.Size(0, 4)
    $splashBarFill.BackColor = [System.Drawing.Color]::FromArgb(0, 200, 255)
    $splashBarBg.Controls.Add($splashBarFill)

    $splashTimer = New-Object System.Windows.Forms.Timer
    $splashTimer.Interval = 20
    $global:splashCount = 0
    $splashTimer.Add_Tick({
        $global:splashCount++
        if ($splash.Opacity -lt 1.0) { $splash.Opacity += 0.08 }
        $currentWidth = [int](($global:splashCount / 60) * 360)
        if ($currentWidth -le 360) { $splashBarFill.Width = $currentWidth }
        if ($global:splashCount -gt 60) { $splashTimer.Stop(); $splash.Close() }
    })
    $splash.Add_Shown({ $splashTimer.Start() })
    $splash.ShowDialog()
    $splash.Dispose()

    $form = New-Object System.Windows.Forms.Form
    $form.Icon = [System.Drawing.SystemIcons]::Application
    $form.ShowIcon = $true
    $form.Text = "Assistente de Formatação Pro ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1120, 690)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $form.BackColor = [System.Drawing.Color]::FromArgb(28, 30, 38)
    $form.ForeColor = [System.Drawing.Color]::FromArgb(230, 230, 230)
    $form.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)

    $global:mouseOffset = $null
    $customTitleBar = New-Object System.Windows.Forms.Panel
    $customTitleBar.Location = New-Object System.Drawing.Point(0, 0)
    $customTitleBar.Size = New-Object System.Drawing.Size(1120, 35)
    $customTitleBar.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22)
    $form.Controls.Add($customTitleBar)

    $customTitleBar.Add_MouseDown({ if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $customTitleBar.Add_MouseMove({
        if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
            $mousePos = [System.Windows.Forms.Control]::MousePosition
            $mousePos.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y)
            $form.Location = $mousePos
        }
    })

    $lblWindowTitle = New-Object System.Windows.Forms.Label
    $lblWindowTitle.Text = "  Assistente de Formatação Pro ($VersaoAtual)"
    $lblWindowTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblWindowTitle.ForeColor = [System.Drawing.Color]::FromArgb(225, 232, 242)
    $lblWindowTitle.AutoSize = $true
    $lblWindowTitle.Location = New-Object System.Drawing.Point(5, 8)
    $customTitleBar.Controls.Add($lblWindowTitle)

    $btnClose = New-Object System.Windows.Forms.Button
    $btnClose.Text = "✕"
    $btnClose.Size = New-Object System.Drawing.Size(45, 35)
    $btnClose.Location = New-Object System.Drawing.Point(1075, 0)
    $btnClose.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnClose.FlatAppearance.BorderSize = 0
    $btnClose.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22)
    $btnClose.ForeColor = [System.Drawing.Color]::FromArgb(225, 230, 240)
    $btnClose.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnClose.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(232, 17, 35); $this.ForeColor = [System.Drawing.Color]::White })
    $btnClose.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22); $this.ForeColor = [System.Drawing.Color]::FromArgb(225, 230, 240) })
    $btnClose.Add_Click({ $form.Close() })
    $customTitleBar.Controls.Add($btnClose)

    $btnMinimize = New-Object System.Windows.Forms.Button
    $btnMinimize.Text = "-"
    $btnMinimize.Size = New-Object System.Drawing.Size(45, 35)
    $btnMinimize.Location = New-Object System.Drawing.Point(1030, 0)
    $btnMinimize.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnMinimize.FlatAppearance.BorderSize = 0
    $btnMinimize.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22)
    $btnMinimize.ForeColor = [System.Drawing.Color]::FromArgb(225, 230, 240)
    $btnMinimize.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnMinimize.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 70); $this.ForeColor = [System.Drawing.Color]::White })
    $btnMinimize.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22); $this.ForeColor = [System.Drawing.Color]::FromArgb(225, 230, 240) })
    $btnMinimize.Add_Click({ $form.WindowState = [System.Windows.Forms.FormWindowState]::Minimized })
    $customTitleBar.Controls.Add($btnMinimize)

    $customToolTip = New-Object System.Windows.Forms.Panel
    $customToolTip.Size = New-Object System.Drawing.Size(340, 145)
    $customToolTip.BackColor = [System.Drawing.Color]::FromArgb(35, 39, 46)
    $customToolTip.Visible = $false
    $customToolTip.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle

    $toolTipLabel = New-Object System.Windows.Forms.Label
    $toolTipLabel.Location = New-Object System.Drawing.Point(8, 8)
    $toolTipLabel.Size = New-Object System.Drawing.Size(322, 128)
    $toolTipLabel.ForeColor = [System.Drawing.Color]::FromArgb(240, 244, 250)
    $toolTipLabel.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $customToolTip.Controls.Add($toolTipLabel)
    $form.Controls.Add($customToolTip)
    $customToolTip.BringToFront()

    $header = New-Object System.Windows.Forms.Panel
    $header.Location = New-Object System.Drawing.Point(0, 35)
    $header.Size = New-Object System.Drawing.Size(1120, 68)
    $header.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 28)
    $form.Controls.Add($header)

    $title = New-Object System.Windows.Forms.Label
    $title.Text = "ASSISTENTE DE FORMATAÇÃO PRO"
    $title.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
    $title.ForeColor = [System.Drawing.Color]::White
    $title.AutoSize = $true
    $title.Location = New-Object System.Drawing.Point(24, 9)
    $header.Controls.Add($title)

    $subTitle = New-Object System.Windows.Forms.Label
    $subTitle.Text = "Central de Automação e Pós-Instalação • Modo Gráfico"
    $subTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $subTitle.ForeColor = [System.Drawing.Color]::FromArgb(185, 198, 215)
    $subTitle.AutoSize = $true
    $subTitle.Location = New-Object System.Drawing.Point(28, 37)
    $header.Controls.Add($subTitle)

    $netBadge = New-Object System.Windows.Forms.Panel
    $netBadge.Location = New-Object System.Drawing.Point(806, 14)
    $netBadge.Size = New-Object System.Drawing.Size(290, 40)
    $netBadge.BackColor = [System.Drawing.Color]::FromArgb(28, 32, 42)
    $netBadge.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
    $header.Controls.Add($netBadge)

    $netDot = New-Object System.Windows.Forms.Panel
    $netDot.Location = New-Object System.Drawing.Point(12, 14)
    $netDot.Size = New-Object System.Drawing.Size(12, 12)
    $netDot.BackColor = [System.Drawing.Color]::FromArgb(120, 130, 145)
    $netBadge.Controls.Add($netDot)

    $lblNetStatus = New-Object System.Windows.Forms.Label
    $lblNetStatus.Text = "Verificando conexão..."
    $lblNetStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $lblNetStatus.ForeColor = [System.Drawing.Color]::FromArgb(225, 232, 242)
    $lblNetStatus.AutoSize = $true
    $lblNetStatus.Location = New-Object System.Drawing.Point(32, 11)
    $netBadge.Controls.Add($lblNetStatus)

    function Update-NetworkStatus {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object {
                $_.OperationalStatus -eq [System.Net.NetworkInformation.OperationalStatus]::Up -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Loopback -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Tunnel -and
                $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth'
            }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Ethernet } | Select-Object -First 1
            $wifi = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Wireless80211 } | Select-Object -First 1
            if ($eth) {
                $mbps = [Math]::Round($eth.Speed / 1000000)
                $speedTxt = if ($mbps -ge 1000) { "$([Math]::Round($mbps / 1000, 1)) Gbps" } elseif ($mbps -gt 0) { "$mbps Mbps" } else { "Ativo" }
                $lblNetStatus.Text = "CABO ETHERNET • $speedTxt"
                $lblNetStatus.ForeColor = [System.Drawing.Color]::FromArgb(0, 255, 165)
                $netDot.BackColor = [System.Drawing.Color]::FromArgb(0, 230, 145)
                $netBadge.BackColor = [System.Drawing.Color]::FromArgb(22, 42, 36)
            } elseif ($wifi) {
                $lblNetStatus.Text = "WI-FI ATIVO • Conecte o Cabo"
                $lblNetStatus.ForeColor = [System.Drawing.Color]::FromArgb(255, 205, 65)
                $netDot.BackColor = [System.Drawing.Color]::FromArgb(255, 190, 40)
                $netBadge.BackColor = [System.Drawing.Color]::FromArgb(46, 38, 22)
            } else {
                $lblNetStatus.Text = "SEM REDE • Cabo Desconectado"
                $lblNetStatus.ForeColor = [System.Drawing.Color]::FromArgb(255, 95, 105)
                $netDot.BackColor = [System.Drawing.Color]::FromArgb(235, 65, 75)
                $netBadge.BackColor = [System.Drawing.Color]::FromArgb(48, 24, 28)
            }
        } catch { $lblNetStatus.Text = "Status de rede indisponível" }
    }
    Update-NetworkStatus
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 3000; $netTimer.Add_Tick({ Update-NetworkStatus }); $netTimer.Start()

    $individualTitle = New-Object System.Windows.Forms.Label
    $individualTitle.Text = "AÇÕES INDIVIDUAIS"
    $individualTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $individualTitle.ForeColor = [System.Drawing.Color]::FromArgb(120, 195, 255)
    $individualTitle.AutoSize = $true
    $individualTitle.Location = New-Object System.Drawing.Point(24, 112)
    $form.Controls.Add($individualTitle)

    $bundleTitle = New-Object System.Windows.Forms.Label
    $bundleTitle.Text = "PACOTES & MANUTENÇÃO"
    $bundleTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $bundleTitle.ForeColor = [System.Drawing.Color]::FromArgb(120, 195, 255)
    $bundleTitle.AutoSize = $true
    $bundleTitle.Location = New-Object System.Drawing.Point(24, 232)
    $form.Controls.Add($bundleTitle)

    $actions = [ordered]@{
        "AtivacaoPlaceholder"        = {}
        "Instalar Google Chrome"     = { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
        "Instalar WinRAR"            = { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
        "Instalar MSI Afterburner"   = { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
        "Instalar Adobe Reader"      = { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
        "Instalar Apenas o Office" = { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
        "Kit Gamer" = {
            Start-Task "Kit Gamer" (Lote @(
                (Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),
                (Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),
                (Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),
                (Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),
                (Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),
                (Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),
                (Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),
                (Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")
            )) -total 8
        }
        "TUDO (Sem MSI e sem Office)" = {
            Start-Task "TUDO Sem MSI e sem Office" (Lote @(
                (Passo 1 3 "Chrome" (W "Google.Chrome")),
                (Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
                (Passo 3 3 "WinRAR" (W "RARLab.WinRAR"))
            )) -total 3
        }
        "INSTALAR TUDO (Sem MSI)" = {
            Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @(
                (Passo 1 4 "Chrome" (W "Google.Chrome")),
                (Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
                (Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),
                (Passo 4 4 "Office" "Install-OfficeDeployment")
            )) -total 4
        }
        "INSTALAR TUDO + Office" = {
            Start-Task "TUDO com Office" (Lote @(
                (Passo 1 5 "Chrome" (W "Google.Chrome")),
                (Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
                (Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),
                (Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),
                (Passo 5 5 "Office" "Install-OfficeDeployment")
            )) -total 5
        }
        "Atualizar Windows" = { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
        "Atualizar Drivers" = { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    }

    $packageTooltips = @{
        "Kit Gamer"                     = "Otimização e Runtimes para Jogos:`n1. Desempenho Máximo de Energia`n2. MSI Afterburner`n3. .NET Desktop Runtime 8`n4. .NET Desktop Runtime 10`n5. Visual C++ Redistributable (AIO/MS)`n6. DirectX Runtimes (WinGet/Web/Offline)`n7. App Oficial da GPU (NVIDIA App, AMD Adrenalin ou Intel)`n8. .NET Framework 3.5";
        "TUDO (Sem MSI e sem Office)" = "Este pacote instala automaticamente:`n• Google Chrome`n• Adobe Acrobat Reader`n• WinRAR";
        "INSTALAR TUDO (Sem MSI)"     = "Este pacote instala automaticamente:`n• Google Chrome`n• Adobe Acrobat Reader`n• WinRAR`n• Microsoft Office (com atalhos)";
        "INSTALAR TUDO + Office"      = "Pacote Completo Avançado:`n• Google Chrome`n• Adobe Acrobat Reader`n• WinRAR`n• MSI Afterburner`n• Microsoft Office (com atalhos)";
        "Atualizar Windows"           = "Varre, baixa e instala todas as atualizações de software pendentes do Windows Update.";
        "Atualizar Drivers"           = "Busca e instala atualizações de drivers oficiais disponíveis via Windows Update."
    }

    $actionNumber = 0
    foreach ($name in $actions.Keys) {
        $actionNumber++
        $lblNum = New-Object System.Windows.Forms.Label
        $lblNum.Text = ("{0:D2}" -f $actionNumber)
        $lblNum.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
        $lblNum.ForeColor = [System.Drawing.Color]::FromArgb(150, 168, 190)
        $lblNum.AutoSize = $true

        if ($actionNumber -eq 1) {
            $lblNum.Location = New-Object System.Drawing.Point(24, 144)
            $form.Controls.Add($lblNum)

            $nomesDivididos = @("Windows AT", "Office AT")
            $acoesDivididas = @(
                { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru
                },
                { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru
                }
            )

            for ($sub = 0; $sub -lt 2; $sub++) {
                $btnSub = New-Object System.Windows.Forms.Button
                $btnSub.Text = $nomesDivididos[$sub]
                $btnSub.Size = New-Object System.Drawing.Size(155, 38)
                $btnSub.Location = New-Object System.Drawing.Point((48 + ($sub * 161)), 134)
                $btnSub.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
                $btnSub.FlatAppearance.BorderSize = 0
                $btnSub.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
                $btnSub.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
                $btnSub.Cursor = [System.Windows.Forms.Cursors]::Hand
                $btnSub.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58)
                $btnSub.ForeColor = [System.Drawing.Color]::FromArgb(245, 248, 252)
                $btnSub.Tag = $acoesDivididas[$sub]

                $btnSub.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 65, 80) })
                $btnSub.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58) })
                $btnSub.Add_Click({
                    try { & $this.Tag } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") }
                })

                $form.Controls.Add($btnSub)
            }
            continue
        }

        $btn = New-Object System.Windows.Forms.Button
        $btn.Text = $name
        $btn.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
        $btn.FlatAppearance.BorderSize = 0
        $btn.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
        $btn.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
        $btn.Cursor = [System.Windows.Forms.Cursors]::Hand

        $baseBg = [System.Drawing.Color]::FromArgb(45, 48, 58)
        $baseFg = [System.Drawing.Color]::FromArgb(245, 248, 252)
        $hoverBg = [System.Drawing.Color]::FromArgb(60, 65, 80)

        if ($name -eq "Kit Gamer") {
            $baseBg = [System.Drawing.Color]::FromArgb(0, 120, 215); $baseFg = [System.Drawing.Color]::White; $hoverBg = [System.Drawing.Color]::FromArgb(20, 140, 240)
        } elseif ($name -match "INSTALAR TUDO") {
            $baseBg = [System.Drawing.Color]::FromArgb(50, 140, 90); $baseFg = [System.Drawing.Color]::White; $hoverBg = [System.Drawing.Color]::FromArgb(70, 160, 110)
        }

        if ($packageTooltips.ContainsKey($name)) {
            $btn.Tag = @{ Acao = $actions[$name]; CorNormal = $baseBg; CorHover = $hoverBg; Tip = $packageTooltips[$name] }
            $btn.Add_MouseEnter({
                $this.BackColor = $this.Tag.CorHover
                $toolTipLabel.Text = $this.Tag.Tip
                $pt = $form.PointToClient([System.Windows.Forms.Cursor]::Position)
                $customToolTip.Location = New-Object System.Drawing.Point(($pt.X + 15), ($pt.Y + 15))
                $customToolTip.Visible = $true; $customToolTip.BringToFront()
            })
            $btn.Add_MouseLeave({ $this.BackColor = $this.Tag.CorNormal; $customToolTip.Visible = $false })
        } else {
            $btn.Tag = @{ Acao = $actions[$name]; CorNormal = $baseBg; CorHover = $hoverBg; Tip = $null }
            $btn.Add_MouseEnter({ $this.BackColor = $this.Tag.CorHover })
            $btn.Add_MouseLeave({ $this.BackColor = $this.Tag.CorNormal })
        }

        if ($actionNumber -le 6) {
            $col = ($actionNumber - 1) % 3; $row = [int][Math]::Floor(($actionNumber - 1) / 3)
            $btn.Size = New-Object System.Drawing.Size(316, 38)
            $btn.Location = New-Object System.Drawing.Point((48 + ($col * 364)), (134 + ($row * 44)))
            $lblNum.Location = New-Object System.Drawing.Point((24 + ($col * 364)), (144 + ($row * 44)))
        } else {
            $colIdx = ($actionNumber - 7) % 3; $rowIdx = [int][Math]::Floor(($actionNumber - 7) / 3)
            $btn.Size = New-Object System.Drawing.Size(316, 38)
            $btn.Location = New-Object System.Drawing.Point((48 + ($colIdx * 364)), (254 + ($rowIdx * 44)))
            $lblNum.Location = New-Object System.Drawing.Point((24 + ($colIdx * 364)), (264 + ($rowIdx * 44)))
        }

        $btn.BackColor = $baseBg; $btn.ForeColor = $baseFg
        $btn.Add_Click({ try { & $this.Tag.Acao } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        $form.Controls.Add($lblNum); $form.Controls.Add($btn)
    }
    $lblNum15 = New-Object System.Windows.Forms.Label; $lblNum15.Text = "15"; $lblNum15.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $lblNum15.ForeColor = [System.Drawing.Color]::FromArgb(150, 168, 190); $lblNum15.AutoSize = $true; $lblNum15.Location = New-Object System.Drawing.Point(752, 352); $form.Controls.Add($lblNum15)
    $btnBackupDrv = New-Object System.Windows.Forms.Button
    $btnBackupDrv.Text = "Backup de Drivers"; $btnBackupDrv.Size = New-Object System.Drawing.Size(154, 38); $btnBackupDrv.Location = New-Object System.Drawing.Point(776, 342)
    $btnBackupDrv.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat; $btnBackupDrv.FlatAppearance.BorderSize = 0
    $btnBackupDrv.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58); $btnBackupDrv.ForeColor = [System.Drawing.Color]::FromArgb(245, 248, 252)
    $btnBackupDrv.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $btnBackupDrv.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnBackupDrv.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 65, 80) })
    $btnBackupDrv.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58) })
    $btnBackupDrv.Add_Click({ try { Start-DriversBackup } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
    $form.Controls.Add($btnBackupDrv)
    $btnRestoreDrv = New-Object System.Windows.Forms.Button
    $btnRestoreDrv.Text = "Restaurar Drivers"; $btnRestoreDrv.Size = New-Object System.Drawing.Size(156, 38); $btnRestoreDrv.Location = New-Object System.Drawing.Point(936, 342)
    $btnRestoreDrv.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat; $btnRestoreDrv.FlatAppearance.BorderSize = 0
    $btnRestoreDrv.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58); $btnRestoreDrv.ForeColor = [System.Drawing.Color]::FromArgb(245, 248, 252)
    $btnRestoreDrv.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $btnRestoreDrv.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnRestoreDrv.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 65, 80) })
    $btnRestoreDrv.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58) })
    $btnRestoreDrv.Add_Click({ try { Start-DriversRestore } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
    $form.Controls.Add($btnRestoreDrv)
    # --- Botao pequeno ao lado do "Instalar Apenas o Office": so copia os atalhos
    foreach ($ctlOff in @($form.Controls)) {
        if (($ctlOff -is [System.Windows.Forms.Button]) -and ($ctlOff.Text -eq "Instalar Apenas o Office")) {
            $ctlOff.Width = 262
            $btnAtalhoOffice = New-Object System.Windows.Forms.Button
            $btnAtalhoOffice.Text = "Atalhos"
            $btnAtalhoOffice.Size = New-Object System.Drawing.Size(50, 38)
            $btnAtalhoOffice.Location = New-Object System.Drawing.Point(($ctlOff.Left + 266), $ctlOff.Top)
            $btnAtalhoOffice.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
            $btnAtalhoOffice.FlatAppearance.BorderSize = 0
            $btnAtalhoOffice.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
            $btnAtalhoOffice.Cursor = [System.Windows.Forms.Cursors]::Hand
            $btnAtalhoOffice.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58)
            $btnAtalhoOffice.ForeColor = [System.Drawing.Color]::FromArgb(245, 248, 252)
            $btnAtalhoOffice.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 65, 80) })
            $btnAtalhoOffice.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58) })
            $btnAtalhoOffice.Add_Click({ try { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
            $global:ttAtalhoOffice = New-Object System.Windows.Forms.ToolTip
            $global:ttAtalhoOffice.SetToolTip($btnAtalhoOffice, "Somente copia os atalhos do Office para a pasta Office 365 na Area de Trabalho.")
            $form.Controls.Add($btnAtalhoOffice)
        }
    }

    # --- Botao ao lado do "Instalar Adobe Reader": SumatraPDF como ALTERNATIVA (leitor de PDF leve)
    foreach ($ctlAdb in @($form.Controls)) {
        if (($ctlAdb -is [System.Windows.Forms.Button]) -and ($ctlAdb.Text -eq "Instalar Adobe Reader")) {
            $ctlAdb.Width = 156
            $ctlAdb.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
            $btnSumatra = New-Object System.Windows.Forms.Button
            $btnSumatra.Text = "Alternativa: SumatraPDF"
            $btnSumatra.Size = New-Object System.Drawing.Size(156, 38)
            $btnSumatra.Location = New-Object System.Drawing.Point(($ctlAdb.Left + 160), $ctlAdb.Top)
            $btnSumatra.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
            $btnSumatra.FlatAppearance.BorderSize = 0
            $btnSumatra.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
            $btnSumatra.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
            $btnSumatra.Cursor = [System.Windows.Forms.Cursors]::Hand
            $btnSumatra.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58)
            $btnSumatra.ForeColor = [System.Drawing.Color]::FromArgb(245, 248, 252)
            $btnSumatra.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 65, 80) })
            $btnSumatra.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(45, 48, 58) })
            $btnSumatra.Add_Click({ try { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
            $global:ttSumatra = New-Object System.Windows.Forms.ToolTip
            $global:ttSumatra.SetToolTip($btnSumatra, "ALTERNATIVA ao Adobe Reader: instala o SumatraPDF, um leitor de PDF leve e gratuito (winget install -e --id SumatraPDF.SumatraPDF).")
            $form.Controls.Add($btnSumatra)
        }
    }

    $modalDrag = { if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) { $global:modalOffset = New-Object System.Drawing.Point($_.X, $_.Y) } }

    $lblNum13 = New-Object System.Windows.Forms.Label; $lblNum13.Text = "13"; $lblNum13.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $lblNum13.ForeColor = [System.Drawing.Color]::FromArgb(150, 168, 190); $lblNum13.AutoSize = $true; $lblNum13.Location = New-Object System.Drawing.Point(24, 352); $form.Controls.Add($lblNum13)

    $btnOpenStoresModal = New-Object System.Windows.Forms.Button
    $btnOpenStoresModal.Text = "Lojas de Jogos"
    $btnOpenStoresModal.Size = New-Object System.Drawing.Size(316, 38)
    $btnOpenStoresModal.Location = New-Object System.Drawing.Point(48, 342)
    $btnOpenStoresModal.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat; $btnOpenStoresModal.FlatAppearance.BorderSize = 0
    $btnOpenStoresModal.BackColor = [System.Drawing.Color]::FromArgb(40, 44, 55); $btnOpenStoresModal.ForeColor = [System.Drawing.Color]::FromArgb(70, 220, 255)
    $btnOpenStoresModal.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $btnOpenStoresModal.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnOpenStoresModal.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(55, 60, 75); $this.ForeColor = [System.Drawing.Color]::White })
    $btnOpenStoresModal.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(40, 44, 55); $this.ForeColor = [System.Drawing.Color]::FromArgb(70, 220, 255) })
    $btnOpenStoresModal.Add_Click({
        $modal = New-Object System.Windows.Forms.Form; $modal.ClientSize = New-Object System.Drawing.Size(460, 300); $modal.StartPosition = "CenterParent"; $modal.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None; $modal.BackColor = [System.Drawing.Color]::FromArgb(28, 30, 38); $modal.ForeColor = [System.Drawing.Color]::FromArgb(230, 230, 230)
        $modal.Add_MouseDown($modalDrag)
        $modal.Add_MouseMove({ if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left -and $global:modalOffset) { $cur = [System.Windows.Forms.Cursor]::Position; $modal.Location = New-Object System.Drawing.Point(($cur.X - $global:modalOffset.X), ($cur.Y - $global:modalOffset.Y)) } })
        $btnCM = New-Object System.Windows.Forms.Button; $btnCM.Text = "✕"; $btnCM.Size = New-Object System.Drawing.Size(40, 30); $btnCM.Location = New-Object System.Drawing.Point(420, 0); $btnCM.FlatStyle = "Flat"; $btnCM.FlatAppearance.BorderSize = 0; $btnCM.Add_Click({ $modal.Close() }); $modal.Controls.Add($btnCM)
        $lblMT = New-Object System.Windows.Forms.Label; $lblMT.Text = "SELECIONE AS LOJAS PARA INSTALAÇÃO:"; $lblMT.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $lblMT.ForeColor = [System.Drawing.Color]::FromArgb(120, 195, 255); $lblMT.AutoSize = $true; $lblMT.Location = New-Object System.Drawing.Point(15, 15); $modal.Controls.Add($lblMT)
        $storeItems = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
        $checkBoxes = @(); $idx = 0
        foreach ($sn in $storeItems.Keys) {
            $idx++; $colI = ($idx - 1) % 2; $rowI = [Math]::Floor(($idx - 1) / 2)
            $chk = New-Object System.Windows.Forms.CheckBox; $chk.Text = $sn; $chk.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $chk.ForeColor = [System.Drawing.Color]::White; $chk.Size = New-Object System.Drawing.Size(195, 30); $chk.Location = New-Object System.Drawing.Point((25 + ($colI * 215)), (65 + ($rowI * 40))); $chk.Tag = $storeItems[$sn]
            $checkBoxes += $chk; $modal.Controls.Add($chk)
        }
        $chkAll = New-Object System.Windows.Forms.CheckBox; $chkAll.Text = "Marcar / Desmarcar Todos"; $chkAll.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkAll.AutoSize = $true; $chkAll.Location = New-Object System.Drawing.Point(250, 205); $chkAll.ForeColor = [System.Drawing.Color]::FromArgb(215, 224, 236); $chkAll.Add_CheckedChanged({ foreach ($c in $checkBoxes) { $c.Checked = $this.Checked } }); $modal.Controls.Add($chkAll)
        $btnOk = New-Object System.Windows.Forms.Button; $btnOk.Text = "Instalar Selecionadas"; $btnOk.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $btnOk.Size = New-Object System.Drawing.Size(400, 42); $btnOk.Location = New-Object System.Drawing.Point(30, 240); $btnOk.FlatStyle = "Flat"; $btnOk.FlatAppearance.BorderSize = 0; $btnOk.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215); $btnOk.ForeColor = [System.Drawing.Color]::White
        $btnOk.Add_Click({
            $sel = @($checkBoxes | Where-Object { $_.Checked })
            if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
            $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" (W "$($c.Tag)") }
            $modal.Close(); Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
        })
        $modal.Controls.Add($btnOk); Reflow-Lojas $checkBoxes; [void]$modal.ShowDialog($form); $modal.Dispose()
    })
    $form.Controls.Add($btnOpenStoresModal)

    $lblNum14 = New-Object System.Windows.Forms.Label; $lblNum14.Text = "14"; $lblNum14.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $lblNum14.ForeColor = [System.Drawing.Color]::FromArgb(150, 168, 190); $lblNum14.AutoSize = $true; $lblNum14.Location = New-Object System.Drawing.Point(388, 352); $form.Controls.Add($lblNum14)

    $btnWhatToDo = New-Object System.Windows.Forms.Button
    $btnWhatToDo.Text = "O que deseja fazer no PC?  (Instalação Personalizada Total)"
    $btnWhatToDo.Size = New-Object System.Drawing.Size(316, 38)
    $btnWhatToDo.Location = New-Object System.Drawing.Point(412, 342)
    $btnWhatToDo.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat; $btnWhatToDo.FlatAppearance.BorderSize = 0
    $btnWhatToDo.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215); $btnWhatToDo.ForeColor = [System.Drawing.Color]::White
    $btnWhatToDo.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $btnWhatToDo.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnWhatToDo.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(20, 140, 240) })
    $btnWhatToDo.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215) })
    $btnWhatToDo.Add_Click({
        $modalPC = New-Object System.Windows.Forms.Form; $modalPC.ClientSize = New-Object System.Drawing.Size(460, 530); $modalPC.StartPosition = "CenterParent"; $modalPC.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None; $modalPC.BackColor = [System.Drawing.Color]::FromArgb(28, 30, 38); $modalPC.ForeColor = [System.Drawing.Color]::FromArgb(230, 230, 230)
        $modalPC.Add_MouseDown($modalDrag)
        $modalPC.Add_MouseMove({ if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left -and $global:modalOffset) { $cur = [System.Windows.Forms.Cursor]::Position; $modalPC.Location = New-Object System.Drawing.Point(($cur.X - $global:modalOffset.X), ($cur.Y - $global:modalOffset.Y)) } })
        $btnCMPC = New-Object System.Windows.Forms.Button; $btnCMPC.Text = "✕"; $btnCMPC.Size = New-Object System.Drawing.Size(40, 30); $btnCMPC.Location = New-Object System.Drawing.Point(420, 0); $btnCMPC.FlatStyle = "Flat"; $btnCMPC.FlatAppearance.BorderSize = 0; $btnCMPC.Add_Click({ $modalPC.Close() }); $modalPC.Controls.Add($btnCMPC)
        $lblMTPC = New-Object System.Windows.Forms.Label; $lblMTPC.Text = "INSTALAÇÃO PERSONALIZADA TOTAL:"; $lblMTPC.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $lblMTPC.ForeColor = [System.Drawing.Color]::FromArgb(120, 195, 255); $lblMTPC.AutoSize = $true; $lblMTPC.Location = New-Object System.Drawing.Point(15, 15); $modalPC.Controls.Add($lblMTPC)

        $allCustomItems = [ordered]@{
            "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner")
            "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"
            "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"
            ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"
            "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"
            "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
            "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App")
            "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate"
        }
        $checkBoxesPC = @(); $idxPC = 0
        foreach ($in in $allCustomItems.Keys) {
            $idxPC++; $colI = ($idxPC - 1) % 2; $rowI = [Math]::Floor(($idxPC - 1) / 2)
            $chkPC = New-Object System.Windows.Forms.CheckBox; $chkPC.Text = $in; $chkPC.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkPC.ForeColor = [System.Drawing.Color]::White; $chkPC.Size = New-Object System.Drawing.Size(200, 28); $chkPC.Location = New-Object System.Drawing.Point((25 + ($colI * 215)), (55 + ($rowI * 36))); $chkPC.Tag = $allCustomItems[$in]
            $checkBoxesPC += $chkPC; $modalPC.Controls.Add($chkPC)
        }
        $chkAllPC = New-Object System.Windows.Forms.CheckBox; $chkAllPC.Text = "Marcar / Desmarcar Todos"; $chkAllPC.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkAllPC.AutoSize = $true; $chkAllPC.Location = New-Object System.Drawing.Point(250, 440); $chkAllPC.ForeColor = [System.Drawing.Color]::FromArgb(215, 224, 236); $chkAllPC.Add_CheckedChanged({ foreach ($c in $checkBoxesPC) { $c.Checked = $this.Checked } }); $modalPC.Controls.Add($chkAllPC)
        $btnOkPC = New-Object System.Windows.Forms.Button; $btnOkPC.Text = "Instalar Recursos Selecionados"; $btnOkPC.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $btnOkPC.Size = New-Object System.Drawing.Size(400, 42); $btnOkPC.Location = New-Object System.Drawing.Point(30, 472); $btnOkPC.FlatStyle = "Flat"; $btnOkPC.FlatAppearance.BorderSize = 0; $btnOkPC.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215); $btnOkPC.ForeColor = [System.Drawing.Color]::White
        $btnOkPC.Add_Click({
            $sel = @($checkBoxesPC | Where-Object { $_.Checked })
            if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }
            $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }
            $modalPC.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count
        })
        $modalPC.Controls.Add($btnOkPC); [void]$modalPC.ShowDialog($form); $modalPC.Dispose()
    })
    $form.Controls.Add($btnWhatToDo)

    $logTitle = New-Object System.Windows.Forms.Label; $logTitle.Text = "CONSOLE DE TAREFAS"; $logTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $logTitle.ForeColor = [System.Drawing.Color]::FromArgb(120, 195, 255); $logTitle.AutoSize = $true; $logTitle.Location = New-Object System.Drawing.Point(24, 396); $form.Controls.Add($logTitle)
    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "Aguardando ação..."; $lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = [System.Drawing.Color]::FromArgb(215, 224, 236); $lblStatus.AutoSize = $true; $lblStatus.Location = New-Object System.Drawing.Point(210, 395); $form.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(24, 420); $progressBarBg.Size = New-Object System.Drawing.Size(1072, 8); $progressBarBg.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 28); $form.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = [System.Drawing.Color]::FromArgb(0, 150, 240); $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-150, 0); $progressPulse.Size = New-Object System.Drawing.Size(150, 8); $progressPulse.BackColor = [System.Drawing.Color]::FromArgb(110, 235, 255); $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -150
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) {
                $step = [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)
                $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + $step)
                Update-CustomProgress $global:progressVal
            }
            $progressPulse.Visible = $true; $global:pulsePos += 28
            if ($global:pulsePos -gt 1072) { $global:pulsePos = -150 }
            $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    })
    $animTimer.Start()

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(24, 436); $logContainer.Size = New-Object System.Drawing.Size(1072, 184); $logContainer.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 28); $form.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(10, 6); $logBox.Size = New-Object System.Drawing.Size(1036, 172); $logBox.BackColor = [System.Drawing.Color]::FromArgb(20, 22, 28); $logBox.ForeColor = [System.Drawing.Color]::FromArgb(235, 240, 248); $logBox.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = [System.Windows.Forms.BorderStyle]::None; $logContainer.Controls.Add($logBox)

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(1054, 0); $customScrollBg.Size = New-Object System.Drawing.Size(18, 184); $customScrollBg.BackColor = [System.Drawing.Color]::FromArgb(26, 30, 40); $customScrollBg.Cursor = [System.Windows.Forms.Cursors]::Hand; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(3, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 180); $customScrollThumb.BackColor = [System.Drawing.Color]::FromArgb(75, 85, 105); $customScrollThumb.Cursor = [System.Windows.Forms.Cursors]::Hand; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800
    $timer.Add_Tick({ Invoke-TickTarefas })
    $timer.Start()

    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "Encerrar Ferramenta"; $sair.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $sair.Size = New-Object System.Drawing.Size(170, 38); $sair.Location = New-Object System.Drawing.Point(24, 634); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = [System.Drawing.Color]::FromArgb(180, 50, 60); $sair.ForeColor = [System.Drawing.Color]::White; $sair.Cursor = "Hand"; $sair.Add_Click({ $form.Close() }); $form.Controls.Add($sair)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair ao concluir"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(210, 655); $chkSair.ForeColor = [System.Drawing.Color]::FromArgb(225, 232, 242); $chkSair.Cursor = "Hand"; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $form.Controls.Add($chkSair)
    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar ao concluir"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(210, 633); $chkReiniciar.ForeColor = [System.Drawing.Color]::FromArgb(255, 190, 90); $chkReiniciar.Cursor = "Hand"; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $form.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar ao concluir"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(370, 633); $chkDesligar.ForeColor = [System.Drawing.Color]::FromArgb(255, 110, 110); $chkDesligar.Cursor = "Hand"; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $form.Controls.Add($chkDesligar)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Gerar relatório"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(322, 655); $chkRelatorio.ForeColor = [System.Drawing.Color]::FromArgb(120, 195, 255); $chkRelatorio.Cursor = "Hand"; $form.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(427, 655); $chkTeste.ForeColor = [System.Drawing.Color]::FromArgb(255, 205, 65); $chkTeste.Cursor = "Hand"; $form.Controls.Add($chkTeste)
    $watermark = New-Object System.Windows.Forms.Label; $watermark.Text = "Desenvolvido por: Elson (Criatividade E Tudo)"; $watermark.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $watermark.ForeColor = [System.Drawing.Color]::FromArgb(185, 198, 215); $watermark.AutoSize = $true; $watermark.Location = New-Object System.Drawing.Point(520, 645); $form.Controls.Add($watermark)
    $lblRuntimeGuiFooter = New-Object System.Windows.Forms.Label; $lblRuntimeGuiFooter.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeGuiFooter.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $lblRuntimeGuiFooter.ForeColor = [System.Drawing.Color]::FromArgb(0, 220, 255); $lblRuntimeGuiFooter.AutoSize = $true; $lblRuntimeGuiFooter.Location = New-Object System.Drawing.Point(775, 645); $form.Controls.Add($lblRuntimeGuiFooter)
    $versaoLabel = New-Object System.Windows.Forms.Label; $versaoLabel.Text = $VersaoAtual; $versaoLabel.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $versaoLabel.ForeColor = [System.Drawing.Color]::FromArgb(0, 200, 255); $versaoLabel.AutoSize = $true; $versaoLabel.Location = New-Object System.Drawing.Point(1055, 645); $form.Controls.Add($versaoLabel)

    $UI = @{ ProgressWidth = 1072; LogLineMin = 14; ThumbMin = 26
        DlgBack = [System.Drawing.Color]::FromArgb(28, 30, 38); DlgPanel = [System.Drawing.Color]::FromArgb(18, 20, 26); DlgBtn = [System.Drawing.Color]::FromArgb(45, 48, 58); DlgHover = [System.Drawing.Color]::FromArgb(60, 65, 80)
        DlgFore = [System.Drawing.Color]::FromArgb(245, 248, 252); DlgMuted = [System.Drawing.Color]::FromArgb(165, 180, 200); DlgAccent = [System.Drawing.Color]::FromArgb(0, 150, 240)
        BarStart = [System.Drawing.Color]::FromArgb(0, 150, 240); StatusBatch = [System.Drawing.Color]::FromArgb(0, 255, 180); StatusSingle = [System.Drawing.Color]::FromArgb(0, 230, 255)
        StatusOk = [System.Drawing.Color]::FromArgb(0, 255, 160); StatusErr = [System.Drawing.Color]::FromArgb(255, 90, 90)
        BarOk = [System.Drawing.Color]::FromArgb(0, 210, 130); BarErr = [System.Drawing.Color]::FromArgb(220, 65, 75) }
    $lblRuntime = $lblRuntimeGuiFooter
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    $netTimer.Stop(); $netTimer.Dispose(); $animTimer.Stop(); $animTimer.Dispose(); $timer.Stop(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'GTA6') {

    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $cBgMain      = [System.Drawing.Color]::FromArgb(11, 8, 16)
    $cBgPanel     = [System.Drawing.Color]::FromArgb(22, 16, 30)
    $cBgHeader    = [System.Drawing.Color]::FromArgb(7, 5, 11)
    $cNeonPink    = [System.Drawing.Color]::FromArgb(255, 61, 139)
    $cNeonCyan    = [System.Drawing.Color]::FromArgb(45, 212, 191)
    $cSunsetOrg   = [System.Drawing.Color]::FromArgb(255, 138, 61)
    $cTabActiveBg = [System.Drawing.Color]::FromArgb(255, 61, 139)
    $cTabActiveFg = [System.Drawing.Color]::FromArgb(255, 255, 255)
    $cTabIdleBg   = [System.Drawing.Color]::FromArgb(22, 16, 30)
    $cTabIdleFg   = [System.Drawing.Color]::FromArgb(245, 238, 250)
    $cTextLight   = [System.Drawing.Color]::FromArgb(245, 238, 250)
    $cTextMuted   = [System.Drawing.Color]::FromArgb(167, 155, 184)
    $cGtaOptText  = [System.Drawing.Color]::FromArgb(245, 238, 250)
    $cGtaOptSub   = [System.Drawing.Color]::FromArgb(205, 196, 220)

    function New-GtaMiniImage {
        param([string]$Tipo, [int]$W = 32, [int]$H = 32)
        $bmp = New-Object System.Drawing.Bitmap($W, $H)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $g.Clear([System.Drawing.Color]::Transparent)

        switch ($Tipo) {
            "LogoVI" {
                $rectSun = New-Object System.Drawing.Rectangle(3, 2, ($W - 6), ($H - 4))
                $brushSun = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                    $rectSun,
                    [System.Drawing.Color]::FromArgb(255, 184, 77),
                    [System.Drawing.Color]::FromArgb(255, 61, 139),
                    90.0
                )
                $g.FillEllipse($brushSun, $rectSun)
                $fnt = New-Object System.Drawing.Font("Segoe UI", [Math]::Max(10, [int]($H * 0.36)), [System.Drawing.FontStyle]::Bold)
                $brDark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(11, 8, 16))
                $brWhite = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
                $g.DrawString("VI", $fnt, $brDark, 8, 6)
                $g.DrawString("VI", $fnt, $brWhite, 7, 5)
            }
            "LogoVIBW" {
                $penRing = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(245, 245, 245), [Math]::Max(2.0, [float]($W * 0.045)))
                $g.DrawEllipse($penRing, 4, 4, ($W - 8), ($H - 8))
                $fnt = New-Object System.Drawing.Font("Segoe UI", [Math]::Max(13, [int]($H * 0.38)), [System.Drawing.FontStyle]::Bold)
                $sf = New-Object System.Drawing.StringFormat
                $sf.Alignment = [System.Drawing.StringAlignment]::Center
                $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
                $rectFull = New-Object System.Drawing.RectangleF(0, 1, $W, $H)
                $g.DrawString("VI", $fnt, [System.Drawing.Brushes]::Black, (New-Object System.Drawing.RectangleF(2, 3, $W, $H)), $sf)
                $g.DrawString("VI", $fnt, [System.Drawing.Brushes]::White, $rectFull, $sf)
            }
            "TabEssenciais" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 61, 139), 2.2)
                $g.DrawRectangle($p, 5, 5, 9, 9)
                $g.DrawRectangle($p, 18, 5, 9, 9)
                $g.DrawRectangle($p, 5, 18, 9, 9)
                $g.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 138, 61))), 18, 18, 9, 9)
            }
            "TabGamer" {
                $br = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 61, 139))
                $g.FillEllipse($br, 3, 8, 12, 16)
                $g.FillEllipse($br, 17, 8, 12, 16)
                $g.FillRectangle($br, 9, 10, 14, 11)
            }
            "TabLojas" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 138, 61), 2.2)
                $g.DrawRectangle($p, 6, 11, 20, 16)
                $g.DrawArc($p, 11, 5, 10, 10, 180, 180)
            }
            "TabSistema" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 61, 139), 2.2)
                $g.DrawEllipse($p, 7, 7, 18, 18)
                $g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 138, 61))), 13, 13, 6, 6)
            }
            "CardChrome" {
                $g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 61, 139))), 4, 4, 24, 24)
                $g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(45, 212, 191))), 10, 10, 12, 12)
            }
            "CardWinRAR" {
                $g.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 138, 61))), 6, 5, 20, 7)
                $g.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(45, 212, 191))), 6, 13, 20, 7)
                $g.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 61, 139))), 6, 21, 20, 7)
            }
            "CardOffice" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 138, 61), 2.5)
                $g.DrawRectangle($p, 7, 5, 18, 22)
                $g.DrawLine($p, 11, 12, 21, 12)
                $g.DrawLine($p, 11, 18, 21, 18)
            }
            "CardAdobe" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 61, 139), 2.5)
                $g.DrawPolygon($p, [System.Drawing.Point[]]@(
                    (New-Object System.Drawing.Point(16, 4)),
                    (New-Object System.Drawing.Point(28, 26)),
                    (New-Object System.Drawing.Point(4, 26))
                ))
            }
            "CardAfterburner" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(45, 212, 191), 2.5)
                $g.DrawArc($p, 4, 6, 24, 24, 180, 180)
                $g.DrawLine((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 61, 139), 2.5)), 16, 20, 24, 10)
            }
            "CardKey" {
                $p = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 184, 77), 2.5)
                $g.DrawEllipse($p, 5, 10, 11, 11)
                $g.DrawLine($p, 16, 15, 27, 15)
                $g.DrawLine($p, 24, 15, 24, 21)
            }
            "CardBundle" {
                $g.FillPolygon((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(45, 212, 191))), [System.Drawing.Point[]]@(
                    (New-Object System.Drawing.Point(18, 4)),
                    (New-Object System.Drawing.Point(8, 17)),
                    (New-Object System.Drawing.Point(15, 17)),
                    (New-Object System.Drawing.Point(13, 28)),
                    (New-Object System.Drawing.Point(24, 15)),
                    (New-Object System.Drawing.Point(17, 15))
                ))
            }
        }
        $g.Dispose()
        return $bmp
    }

    $splashGta = New-Object System.Windows.Forms.Form
    $splashGta.ClientSize = New-Object System.Drawing.Size(520, 270)
    $splashGta.StartPosition = "CenterScreen"
    $splashGta.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $splashGta.BackColor = [System.Drawing.Color]::FromArgb(10, 10, 10)
    $splashGta.ForeColor = [System.Drawing.Color]::White
    $splashGta.Opacity = 0.0

    $picSplashVI = New-Object System.Windows.Forms.PictureBox
    $picSplashVI.Size = New-Object System.Drawing.Size(84, 84)
    $picSplashVI.Location = New-Object System.Drawing.Point(218, 26)
    $picSplashVI.Image = New-GtaMiniImage -Tipo "LogoVIBW" -W 84 -H 84
    $splashGta.Controls.Add($picSplashVI)

    $lblSplashGtaTitle = New-Object System.Windows.Forms.Label
    $lblSplashGtaTitle.Text = "ASSISTENTE DE FORMATAÇÃO • GTA 6"
    $lblSplashGtaTitle.Font = New-Object System.Drawing.Font("Segoe UI", 12.5, [System.Drawing.FontStyle]::Bold)
    $lblSplashGtaTitle.ForeColor = [System.Drawing.Color]::White
    $lblSplashGtaTitle.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
    $lblSplashGtaTitle.Size = New-Object System.Drawing.Size(480, 28)
    $lblSplashGtaTitle.Location = New-Object System.Drawing.Point(20, 118)
    $splashGta.Controls.Add($lblSplashGtaTitle)

    $lblSplashGtaSub = New-Object System.Windows.Forms.Label
    $lblSplashGtaSub.Text = "Carregando..."
    $lblSplashGtaSub.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblSplashGtaSub.ForeColor = [System.Drawing.Color]::FromArgb(195, 195, 195)
    $lblSplashGtaSub.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
    $lblSplashGtaSub.Size = New-Object System.Drawing.Size(480, 22)
    $lblSplashGtaSub.Location = New-Object System.Drawing.Point(20, 150)
    $splashGta.Controls.Add($lblSplashGtaSub)

    $lblSplashGtaAuthor = New-Object System.Windows.Forms.Label
    $lblSplashGtaAuthor.Text = "Elson (Criatividade E Tudo) • $VersaoAtual"
    $lblSplashGtaAuthor.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblSplashGtaAuthor.ForeColor = [System.Drawing.Color]::FromArgb(135, 135, 135)
    $lblSplashGtaAuthor.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
    $lblSplashGtaAuthor.Size = New-Object System.Drawing.Size(480, 20)
    $lblSplashGtaAuthor.Location = New-Object System.Drawing.Point(20, 176)
    $splashGta.Controls.Add($lblSplashGtaAuthor)

    $splashGtaBarBg = New-Object System.Windows.Forms.Panel
    $splashGtaBarBg.Location = New-Object System.Drawing.Point(60, 216)
    $splashGtaBarBg.Size = New-Object System.Drawing.Size(400, 6)
    $splashGtaBarBg.BackColor = [System.Drawing.Color]::FromArgb(38, 38, 38)
    $splashGta.Controls.Add($splashGtaBarBg)

    $splashGtaBarFill = New-Object System.Windows.Forms.Panel
    $splashGtaBarFill.Location = New-Object System.Drawing.Point(0, 0)
    $splashGtaBarFill.Size = New-Object System.Drawing.Size(0, 6)
    $splashGtaBarFill.BackColor = [System.Drawing.Color]::FromArgb(255, 61, 139)
    $splashGtaBarBg.Controls.Add($splashGtaBarFill)

    $splashGtaTimer = New-Object System.Windows.Forms.Timer
    $splashGtaTimer.Interval = 22
    $global:splashGtaStep = 0
    $splashGtaTimer.Add_Tick({
        $global:splashGtaStep++
        if ($splashGta.Opacity -lt 1.0) { $splashGta.Opacity = [Math]::Min(1.0, $splashGta.Opacity + 0.1) }
        $pct = [Math]::Min(1.0, ($global:splashGtaStep / 50.0))
        $splashGtaBarFill.Width = [int]($pct * 400)
        if ($global:splashGtaStep -ge 50) {
            $splashGtaTimer.Stop()
            $splashGta.Close()
        }
    })
    $splashGta.Add_Shown({ $splashGtaTimer.Start() })
    [void]$splashGta.ShowDialog()
    $splashGtaTimer.Dispose()
    $splashGta.Dispose()

    $global:tasks = New-Object System.Collections.ArrayList
    $global:totalEtapas = 0
    $global:etapaAtual = 0
    $global:isBatchTask = $false
    $global:appStartTime = Get-Date
    $global:lastTaskDuration = ""

    $form = New-Object System.Windows.Forms.Form
    $form.Icon = [System.Drawing.SystemIcons]::Application
    $form.Text = "Assistente de Formatação Pro - GTA VI ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1140, 700)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $form.BackColor = $cBgMain
    $form.ForeColor = $cTextLight
    $form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

    $global:mouseOffset = $null
    $customTitleBar = New-Object System.Windows.Forms.Panel
    $customTitleBar.Location = New-Object System.Drawing.Point(0, 0)
    $customTitleBar.Size = New-Object System.Drawing.Size(1140, 34)
    $customTitleBar.BackColor = $cBgHeader
    $form.Controls.Add($customTitleBar)

    $customTitleBar.Add_MouseDown({ if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $customTitleBar.Add_MouseMove({
        if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) {
            $mousePos = [System.Windows.Forms.Control]::MousePosition
            $mousePos.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y)
            $form.Location = $mousePos
        }
    })

    $lblWindowTitle = New-Object System.Windows.Forms.Label
    $lblWindowTitle.Text = "  Assistente de Formatação Pro • GTA VI ($VersaoAtual)"
    $lblWindowTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $lblWindowTitle.ForeColor = $cTextMuted
    $lblWindowTitle.AutoSize = $true
    $lblWindowTitle.Location = New-Object System.Drawing.Point(8, 8)
    $customTitleBar.Controls.Add($lblWindowTitle)

    $btnClose = New-Object System.Windows.Forms.Button
    $btnClose.Text = "✕"
    $btnClose.Size = New-Object System.Drawing.Size(44, 34)
    $btnClose.Location = New-Object System.Drawing.Point(1096, 0)
    $btnClose.FlatStyle = "Flat"; $btnClose.FlatAppearance.BorderSize = 0
    $btnClose.BackColor = $cBgHeader; $btnClose.ForeColor = $cTextLight
    $btnClose.Cursor = "Hand"
    $btnClose.Add_MouseEnter({ $this.BackColor = $cNeonPink })
    $btnClose.Add_MouseLeave({ $this.BackColor = $cBgHeader })
    $btnClose.Add_Click({ $form.Close() })
    $customTitleBar.Controls.Add($btnClose)

    $btnMinimize = New-Object System.Windows.Forms.Button
    $btnMinimize.Text = "—"
    $btnMinimize.Size = New-Object System.Drawing.Size(44, 34)
    $btnMinimize.Location = New-Object System.Drawing.Point(1052, 0)
    $btnMinimize.FlatStyle = "Flat"; $btnMinimize.FlatAppearance.BorderSize = 0
    $btnMinimize.BackColor = $cBgHeader; $btnMinimize.ForeColor = $cTextLight
    $btnMinimize.Cursor = "Hand"
    $btnMinimize.Add_MouseEnter({ $this.BackColor = $cBgPanel })
    $btnMinimize.Add_MouseLeave({ $this.BackColor = $cBgHeader })
    $btnMinimize.Add_Click({ $form.WindowState = [System.Windows.Forms.FormWindowState]::Minimized })
    $customTitleBar.Controls.Add($btnMinimize)

    $header = New-Object System.Windows.Forms.Panel
    $header.Location = New-Object System.Drawing.Point(0, 34)
    $header.Size = New-Object System.Drawing.Size(1140, 72)
    $header.BackColor = [System.Drawing.Color]::FromArgb(15, 10, 22)
    $form.Controls.Add($header)

    $picHeaderVI = New-Object System.Windows.Forms.PictureBox
    $picHeaderVI.Size = New-Object System.Drawing.Size(48, 48)
    $picHeaderVI.Location = New-Object System.Drawing.Point(24, 12)
    $picHeaderVI.Image = New-GtaMiniImage -Tipo "LogoVI" -W 48 -H 48
    $header.Controls.Add($picHeaderVI)

    $sunsetStrip = New-Object System.Windows.Forms.Panel
    $sunsetStrip.Location = New-Object System.Drawing.Point(0, 105)
    $sunsetStrip.Size = New-Object System.Drawing.Size(1140, 3)
    $sunsetStrip.Add_Paint({
        $br = New-Object System.Drawing.Drawing2D.LinearGradientBrush($this.ClientRectangle, [System.Drawing.Color]::FromArgb(255, 61, 139), [System.Drawing.Color]::FromArgb(255, 138, 61), 0.0)
        $_.Graphics.FillRectangle($br, $this.ClientRectangle)
        $br.Dispose()
    })
    $form.Controls.Add($sunsetStrip)
    $sunsetStrip.BringToFront()

    $title = New-Object System.Windows.Forms.Label
    $title.Text = "ASSISTENTE DE FORMATAÇÃO • GTA 6"
    $title.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
    $title.ForeColor = $cTextLight
    $title.AutoSize = $true
    $title.Location = New-Object System.Drawing.Point(84, 11)
    $header.Controls.Add($title)

    $subTitle = New-Object System.Windows.Forms.Label
    $subTitle.Text = "Modo GTA 6 • Elson (Criatividade E Tudo)"
    $subTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $subTitle.ForeColor = $cSunsetOrg
    $subTitle.AutoSize = $true
    $subTitle.Location = New-Object System.Drawing.Point(86, 40)
    $header.Controls.Add($subTitle)

    $netBadge = New-Object System.Windows.Forms.Panel
    $netBadge.Location = New-Object System.Drawing.Point(820, 16)
    $netBadge.Size = New-Object System.Drawing.Size(296, 40)
    $netBadge.BackColor = $cBgPanel
    $netBadge.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
    $header.Controls.Add($netBadge)

    $netDot = New-Object System.Windows.Forms.Panel
    $netDot.Location = New-Object System.Drawing.Point(12, 14)
    $netDot.Size = New-Object System.Drawing.Size(12, 12)
    $netDot.BackColor = $cNeonCyan
    $netBadge.Controls.Add($netDot)

    $lblNetStatus = New-Object System.Windows.Forms.Label
    $lblNetStatus.Text = "Verificando conexão..."
    $lblNetStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $lblNetStatus.ForeColor = $cTextLight
    $lblNetStatus.AutoSize = $true
    $lblNetStatus.Location = New-Object System.Drawing.Point(32, 11)
    $netBadge.Controls.Add($lblNetStatus)

    function Update-NetworkStatus {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object {
                $_.OperationalStatus -eq [System.Net.NetworkInformation.OperationalStatus]::Up -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Loopback -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Tunnel -and
                $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth'
            }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Ethernet } | Select-Object -First 1
            $wifi = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Wireless80211 } | Select-Object -First 1
            if ($eth) {
                $mbps = [Math]::Round($eth.Speed / 1000000)
                $speedTxt = if ($mbps -ge 1000) { "$([Math]::Round($mbps / 1000, 1)) Gbps" } elseif ($mbps -gt 0) { "$mbps Mbps" } else { "Ativo" }
                $lblNetStatus.Text = "CABO ETHERNET • $speedTxt"
                $lblNetStatus.ForeColor = $cNeonCyan
                $netDot.BackColor = $cNeonCyan
            } elseif ($wifi) {
                $lblNetStatus.Text = "WI-FI ATIVO • Conecte o Cabo"
                $lblNetStatus.ForeColor = $cSunsetOrg
                $netDot.BackColor = $cSunsetOrg
            } else {
                $lblNetStatus.Text = "SEM REDE • Cabo Desconectado"
                $lblNetStatus.ForeColor = $cNeonPink
                $netDot.BackColor = $cNeonPink
            }
        } catch { $lblNetStatus.Text = "Status de rede indisponível" }
    }
    Update-NetworkStatus
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 3000; $netTimer.Add_Tick({ Update-NetworkStatus }); $netTimer.Start()

    $tabBar = New-Object System.Windows.Forms.Panel
    $tabBar.Location = New-Object System.Drawing.Point(24, 116)
    $tabBar.Size = New-Object System.Drawing.Size(1092, 44)
    $tabBar.BackColor = $cBgMain
    $form.Controls.Add($tabBar)

    $tabPages = @{}
    $tabButtons = @{}

    function Select-GtaTab([string]$TabKey) {
        foreach ($k in $tabPages.Keys) {
            $isSel = ($k -eq $TabKey)
            $tabPages[$k].Visible = $isSel
            $btnT = $tabButtons[$k]
            if ($isSel) {
                $btnT.BackColor = $cTabActiveBg
                $btnT.ForeColor = $cTabActiveFg
            } else {
                $btnT.BackColor = $cTabIdleBg
                $btnT.ForeColor = $cTextMuted
            }
        }
    }

    $tabsMeta = @(
        @{ Key = "Essenciais"; Titulo = "Essenciais";    Icone = "TabEssenciais"; X = 0 },
        @{ Key = "Pacotes";    Titulo = "Pacotes Gamer"; Icone = "TabGamer";      X = 276 },
        @{ Key = "Lojas";      Titulo = "Lojas & Extra"; Icone = "TabLojas";      X = 552 },
        @{ Key = "Sistema";    Titulo = "Sistema";       Icone = "TabSistema";    X = 828 }
    )

    foreach ($tm in $tabsMeta) {
        $bTab = New-Object System.Windows.Forms.Button
        $bTab.Text = "  " + $tm.Titulo
        $bTab.Size = New-Object System.Drawing.Size(264, 40)
        $bTab.Location = New-Object System.Drawing.Point($tm.X, 2)
        $bTab.FlatStyle = "Flat"; $bTab.FlatAppearance.BorderSize = 0
        $bTab.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
        # icone desenhado em 32x32 (tamanho para o qual foi projetado) com margem esquerda de 12px, sem cortar
        $icoTab = New-GtaMiniImage -Tipo $tm.Icone -W 32 -H 32
        $bmpTab = New-Object System.Drawing.Bitmap(48, 32)
        $gTab = [System.Drawing.Graphics]::FromImage($bmpTab); $gTab.DrawImage($icoTab, 12, 0, 32, 32); $gTab.Dispose(); $icoTab.Dispose()
        $bTab.Image = $bmpTab
        $bTab.UseMnemonic = $false
        $bTab.ImageAlign = [System.Drawing.ContentAlignment]::MiddleLeft
        $bTab.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
        $bTab.Cursor = "Hand"
        $bTab.Tag = $tm.Key
        $bTab.Add_Click({ Select-GtaTab $this.Tag })
        $tabBar.Controls.Add($bTab)
        $tabButtons[$tm.Key] = $bTab

        $pnlPage = New-Object System.Windows.Forms.Panel
        $pnlPage.Location = New-Object System.Drawing.Point(24, 166)
        $pnlPage.Size = New-Object System.Drawing.Size(1092, 224)
        $pnlPage.BackColor = [System.Drawing.Color]::FromArgb(15, 10, 22)
        $pnlPage.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
        $pnlPage.Visible = $false
        $form.Controls.Add($pnlPage)
        $tabPages[$tm.Key] = $pnlPage
    }

    function Add-GtaActionCard {
        param($Parent, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$Titulo, [string]$Sub, [string]$IconeTipo, [System.Drawing.Color]$AccentColor, [scriptblock]$Acao)
        $card = New-Object System.Windows.Forms.Panel
        $card.Location = New-Object System.Drawing.Point($X, $Y)
        $card.Size = New-Object System.Drawing.Size($W, $H)
        $card.BackColor = $cBgPanel
        $card.Cursor = "Hand"

        $strip = New-Object System.Windows.Forms.Panel
        $strip.Location = New-Object System.Drawing.Point(0, 0)
        $strip.Size = New-Object System.Drawing.Size(5, $H)
        $strip.BackColor = $AccentColor
        $card.Controls.Add($strip)

        $pic = New-Object System.Windows.Forms.PictureBox
        $pic.Location = New-Object System.Drawing.Point(14, [int](($H - 32) / 2))
        $pic.Size = New-Object System.Drawing.Size(32, 32)
        $pic.Image = New-GtaMiniImage -Tipo $IconeTipo -W 32 -H 32
        $pic.Enabled = $false
        $card.Controls.Add($pic)

        $textX = 54
        $textW = [Math]::Max(80, $W - $textX - 12)

        $lblT = New-Object System.Windows.Forms.Label
        $lblT.Text = $Titulo
        $lblT.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
        $lblT.ForeColor = $cGtaOptText
        $lblT.Location = New-Object System.Drawing.Point($textX, 12)
        $lblT.Size = New-Object System.Drawing.Size($textW, 22)
        $lblT.Cursor = "Hand"
        $card.Controls.Add($lblT)

        $lblS = New-Object System.Windows.Forms.Label
        $lblS.Text = $Sub
        $lblS.Font = New-Object System.Drawing.Font("Segoe UI", 9)
        $lblS.ForeColor = $cGtaOptSub
        $lblS.Location = New-Object System.Drawing.Point($textX, 36)
        $lblS.Size = New-Object System.Drawing.Size($textW, [Math]::Max(24, $H - 42))
        $lblS.Cursor = "Hand"
        $card.Controls.Add($lblS)

        $card.Tag = $Acao
        $card.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(38, 27, 52) })
        $card.Add_MouseLeave({ if (-not $this.ClientRectangle.Contains($this.PointToClient([System.Windows.Forms.Cursor]::Position))) { $this.BackColor = [System.Drawing.Color]::FromArgb(22, 16, 30) } })
        $card.Add_Click({ try { & $this.Tag } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        foreach ($lbl in @($lblT, $lblS)) {
            $lbl.Add_MouseEnter({ $this.Parent.BackColor = [System.Drawing.Color]::FromArgb(38, 27, 52) })
            $lbl.Add_MouseLeave({ $pc = $this.Parent; if (-not $pc.ClientRectangle.Contains($pc.PointToClient([System.Windows.Forms.Cursor]::Position))) { $pc.BackColor = [System.Drawing.Color]::FromArgb(22, 16, 30) } })
            $lbl.Add_Click({ try { & $this.Parent.Tag } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        }
        $Parent.Controls.Add($card)
    }

    $pEss = $tabPages["Essenciais"]
    Add-GtaActionCard -Parent $pEss -X 18  -Y 16  -W 340 -H 88 -Titulo "Windows AT" -Sub "Ativação do Windows" -IconeTipo "CardKey" -AccentColor $cSunsetOrg -Acao {
        Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru
    }
    Add-GtaActionCard -Parent $pEss -X 376 -Y 16  -W 340 -H 88 -Titulo "Office AT" -Sub "Ativação do Office (Ohook)" -IconeTipo "CardKey" -AccentColor $cNeonPink -Acao {
        Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru
    }
    Add-GtaActionCard -Parent $pEss -X 734 -Y 16  -W 340 -H 88 -Titulo "Instalar Google Chrome" -Sub "Navegador + Barra de Tarefas" -IconeTipo "CardChrome" -AccentColor $cNeonCyan -Acao {
        Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome")))
    }
    # Linha 2 (6 cards): o SumatraPDF entra como ALTERNATIVA ao Adobe Reader
    Add-GtaActionCard -Parent $pEss -X 18  -Y 118 -W 166 -H 88 -Titulo "WinRAR" -Sub "Compactador + Chave" -IconeTipo "CardWinRAR" -AccentColor $cSunsetOrg -Acao {
        Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR")))
    }
    Add-GtaActionCard -Parent $pEss -X 196 -Y 118 -W 166 -H 88 -Titulo "Adobe Reader" -Sub "Leitor de PDF" -IconeTipo "CardAdobe" -AccentColor $cNeonPink -Acao {
        Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")))
    }
    Add-GtaActionCard -Parent $pEss -X 374 -Y 118 -W 166 -H 88 -Titulo "SumatraPDF" -Sub "Alternativa ao Adobe Reader" -IconeTipo "CardAdobe" -AccentColor $cNeonCyan -Acao {
        Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF")))
    }
    Add-GtaActionCard -Parent $pEss -X 552 -Y 118 -W 166 -H 88 -Titulo "Afterburner" -Sub "MSI • Monitoramento de GPU" -IconeTipo "CardAfterburner" -AccentColor $cNeonCyan -Acao {
        Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner")))
    }
    Add-GtaActionCard -Parent $pEss -X 730 -Y 118 -W 166 -H 88 -Titulo "Office" -Sub "Office + Atalhos na Área de Trabalho" -IconeTipo "CardOffice" -AccentColor $cSunsetOrg -Acao {
        Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment"))
    }
    Add-GtaActionCard -Parent $pEss -X 908 -Y 118 -W 166 -H 88 -Titulo "Atalhos" -Sub "do Office" -IconeTipo "CardOffice" -AccentColor $cNeonCyan -Acao {
        Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts"))
    }

    $pPac = $tabPages["Pacotes"]
    Add-GtaActionCard -Parent $pPac -X 18 -Y 16 -W 518 -H 88 -Titulo "Kit Gamer" -Sub "Desempenho Máximo • MSI Afterburner • .NET 8/10 • VC++ • DirectX • GPU • .NET 3.5" -IconeTipo "TabGamer" -AccentColor $cNeonCyan -Acao {
        Start-Task "Kit Gamer" (Lote @(
            (Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),
            (Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),
            (Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),
            (Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),
            (Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),
            (Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),
            (Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")
        )) -total 8
    }
    Add-GtaActionCard -Parent $pPac -X 556 -Y 16 -W 518 -H 88 -Titulo "TUDO (Sem MSI e sem Office)" -Sub "Google Chrome • Adobe Acrobat Reader • WinRAR" -IconeTipo "CardBundle" -AccentColor $cSunsetOrg -Acao {
        Start-Task "TUDO Sem MSI e sem Office" (Lote @(
            (Passo 1 3 "Chrome" (W "Google.Chrome")),
            (Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 3 "WinRAR" (W "RARLab.WinRAR"))
        )) -total 3
    }
    Add-GtaActionCard -Parent $pPac -X 18 -Y 118 -W 518 -H 88 -Titulo "INSTALAR TUDO (Sem MSI)" -Sub "Chrome • Adobe Reader • WinRAR • Office" -IconeTipo "CardBundle" -AccentColor $cNeonPink -Acao {
        Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @(
            (Passo 1 4 "Chrome" (W "Google.Chrome")),
            (Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 4 "Office" "Install-OfficeDeployment")
        )) -total 4
    }
    Add-GtaActionCard -Parent $pPac -X 556 -Y 118 -W 518 -H 88 -Titulo "INSTALAR TUDO + Office" -Sub "Chrome • Adobe Reader • WinRAR • MSI Afterburner • Office" -IconeTipo "LogoVI" -AccentColor $cNeonCyan -Acao {
        Start-Task "TUDO com Office" (Lote @(
            (Passo 1 5 "Chrome" (W "Google.Chrome")),
            (Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 5 5 "Office" "Install-OfficeDeployment")
        )) -total 5
    }

    $pLoj = $tabPages["Lojas"]
    $lblLojasTitle = New-Object System.Windows.Forms.Label
    $lblLojasTitle.Text = "Lojas de Jogos:"
    $lblLojasTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblLojasTitle.ForeColor = $cNeonCyan
    $lblLojasTitle.AutoSize = $true
    $lblLojasTitle.Location = New-Object System.Drawing.Point(20, 14)
    $pLoj.Controls.Add($lblLojasTitle)

    $storeItems = [ordered]@{
        "Steam"            = "Valve.Steam"
        "Epic Games Store" = "EpicGames.EpicGamesLauncher"
        "GOG Galaxy"       = "GOG.Galaxy"
        "EA App"           = "ElectronicArts.EAApp"
        "Ubisoft Connect"  = "Ubisoft.Connect"
        "Battle.net"       = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App"
    }
    $gtaStoreChecks = @()
    $sIdx = 0
    foreach ($sn in $storeItems.Keys) {
        $sIdx++
        $colS = ($sIdx - 1) % 3
        $rowS = [Math]::Floor(($sIdx - 1) / 3)
        $chkS = New-Object System.Windows.Forms.CheckBox
        $chkS.Text = "  $sn"
        $chkS.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
        $chkS.ForeColor = $cGtaOptText
        $chkS.BackColor = $cBgPanel
        $chkS.Padding = New-Object System.Windows.Forms.Padding(10, 0, 0, 0)
        $chkS.Size = New-Object System.Drawing.Size(220, 42)
        $chkS.Location = New-Object System.Drawing.Point((20 + ($colS * 232)), (44 + ($rowS * 52)))
        $chkS.Tag = $storeItems[$sn]
        $chkS.Cursor = "Hand"
        $gtaStoreChecks += $chkS
        $pLoj.Controls.Add($chkS)
    }

    $btnInstLojasGta = New-Object System.Windows.Forms.Button
    $btnInstLojasGta.Text = "Instalar Lojas Selecionadas"
    $btnInstLojasGta.Size = New-Object System.Drawing.Size(340, 46)
    $btnInstLojasGta.Location = New-Object System.Drawing.Point(20, 158)
    $btnInstLojasGta.FlatStyle = "Flat"; $btnInstLojasGta.FlatAppearance.BorderSize = 0
    $btnInstLojasGta.BackColor = $cNeonPink; $btnInstLojasGta.ForeColor = $cTextLight
    $btnInstLojasGta.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $btnInstLojasGta.Cursor = "Hand"
    $btnInstLojasGta.Add_Click({
        $sel = @($gtaStoreChecks | Where-Object { $_.Checked })
        if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0
        foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $pLoj.Controls.Add($btnInstLojasGta)

    $btnCustomTotalGta = New-Object System.Windows.Forms.Button
    $btnCustomTotalGta.Text = "Instalação Personalizada Total"
    $btnCustomTotalGta.Size = New-Object System.Drawing.Size(344, 46)
    $btnCustomTotalGta.Location = New-Object System.Drawing.Point(376, 158)
    $btnCustomTotalGta.FlatStyle = "Flat"; $btnCustomTotalGta.FlatAppearance.BorderSize = 1; $btnCustomTotalGta.FlatAppearance.BorderColor = $cNeonCyan
    $btnCustomTotalGta.BackColor = $cBgPanel; $btnCustomTotalGta.ForeColor = $cGtaOptText
    $btnCustomTotalGta.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $btnCustomTotalGta.Cursor = "Hand"
    $btnCustomTotalGta.Add_Click({
        $modalPC = New-Object System.Windows.Forms.Form; $modalPC.ClientSize = New-Object System.Drawing.Size(470, 540); $modalPC.StartPosition = "CenterParent"; $modalPC.FormBorderStyle = "None"; $modalPC.BackColor = $cBgMain; $modalPC.ForeColor = $cTextLight
        $btnCMPC = New-Object System.Windows.Forms.Button; $btnCMPC.Text = "✕"; $btnCMPC.Size = New-Object System.Drawing.Size(42, 32); $btnCMPC.Location = New-Object System.Drawing.Point(428, 0); $btnCMPC.FlatStyle = "Flat"; $btnCMPC.FlatAppearance.BorderSize = 0; $btnCMPC.ForeColor = $cTextLight; $btnCMPC.Add_Click({ $modalPC.Close() }); $modalPC.Controls.Add($btnCMPC)
        $lblMTPC = New-Object System.Windows.Forms.Label; $lblMTPC.Text = "INSTALAÇÃO PERSONALIZADA TOTAL:"; $lblMTPC.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold); $lblMTPC.ForeColor = $cNeonCyan; $lblMTPC.AutoSize = $true; $lblMTPC.Location = New-Object System.Drawing.Point(18, 14); $modalPC.Controls.Add($lblMTPC)
        $allCustomItems = [ordered]@{
            "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner")
            "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"
            "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"
            ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"
            "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"
            "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
            "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App")
            "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate"
        }
        $checkBoxesPC = @(); $idxPC = 0
        foreach ($in in $allCustomItems.Keys) {
            $idxPC++; $colI = ($idxPC - 1) % 2; $rowI = [Math]::Floor(($idxPC - 1) / 2)
            $chkPC = New-Object System.Windows.Forms.CheckBox; $chkPC.Text = $in; $chkPC.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkPC.ForeColor = $cGtaOptText; $chkPC.Size = New-Object System.Drawing.Size(205, 28); $chkPC.Location = New-Object System.Drawing.Point((22 + ($colI * 220)), (52 + ($rowI * 36))); $chkPC.Tag = $allCustomItems[$in]
            $checkBoxesPC += $chkPC; $modalPC.Controls.Add($chkPC)
        }
        $chkAllPC = New-Object System.Windows.Forms.CheckBox; $chkAllPC.Text = "Marcar / Desmarcar Todos"; $chkAllPC.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkAllPC.AutoSize = $true; $chkAllPC.Location = New-Object System.Drawing.Point(255, 444); $chkAllPC.ForeColor = $cSunsetOrg; $chkAllPC.Add_CheckedChanged({ foreach ($c in $checkBoxesPC) { $c.Checked = $this.Checked } }); $modalPC.Controls.Add($chkAllPC)
        $btnOkPC = New-Object System.Windows.Forms.Button; $btnOkPC.Text = "Instalar Recursos Selecionados"; $btnOkPC.Size = New-Object System.Drawing.Size(420, 44); $btnOkPC.Location = New-Object System.Drawing.Point(25, 478); $btnOkPC.FlatStyle = "Flat"; $btnOkPC.FlatAppearance.BorderSize = 0; $btnOkPC.BackColor = $cNeonPink; $btnOkPC.ForeColor = $cTextLight; $btnOkPC.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
        $btnOkPC.Add_Click({
            $sel = @($checkBoxesPC | Where-Object { $_.Checked })
            if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }
            $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }
            $modalPC.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count
        })
        $modalPC.Controls.Add($btnOkPC); [void]$modalPC.ShowDialog($form); $modalPC.Dispose()
    })
    $pLoj.Controls.Add($btnCustomTotalGta)

    $posterBox = New-Object System.Windows.Forms.Panel
    $posterBox.Location = New-Object System.Drawing.Point(736, 16)
    $posterBox.Size = New-Object System.Drawing.Size(336, 188)
    $posterBox.BackColor = $cBgPanel
    $posterBox.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle
    $pLoj.Controls.Add($posterBox)

    $picPoster = New-Object System.Windows.Forms.PictureBox
    $picPoster.Size = New-Object System.Drawing.Size(64, 64)
    $picPoster.Location = New-Object System.Drawing.Point(136, 20)
    $picPoster.Image = New-GtaMiniImage -Tipo "LogoVI" -W 64 -H 64
    $posterBox.Controls.Add($picPoster)

    $lblPosterTxt = New-Object System.Windows.Forms.Label
    $lblPosterTxt.Text = "GTA 6 • MODO SIMPLES`nMarque as lojas ou abra o seletor total."
    $lblPosterTxt.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $lblPosterTxt.ForeColor = $cGtaOptText
    $lblPosterTxt.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
    $lblPosterTxt.Size = New-Object System.Drawing.Size(316, 68)
    $lblPosterTxt.Location = New-Object System.Drawing.Point(10, 96)
    $posterBox.Controls.Add($lblPosterTxt)

    $pSis = $tabPages["Sistema"]
    Add-GtaActionCard -Parent $pSis -X 18 -Y 24 -W 264 -H 172 -Titulo "Atualizar Windows" -Sub "Varre, baixa e instala atualizações do Windows Update." -IconeTipo "TabSistema" -AccentColor $cNeonCyan -Acao {
        Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate"))
    }
    Add-GtaActionCard -Parent $pSis -X 294 -Y 24 -W 264 -H 172 -Titulo "Atualizar Drivers" -Sub "Busca e instala drivers oficiais via Windows Update." -IconeTipo "CardAfterburner" -AccentColor $cNeonPink -Acao {
        Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate"))
    }
    Add-GtaActionCard -Parent $pSis -X 570 -Y 24 -W 264 -H 172 -Titulo "Backup de Drivers" -Sub "Exporta os drivers instalados para guardar antes de formatar." -IconeTipo "TabSistema" -AccentColor $cNeonCyan -Acao {
        Start-DriversBackup
    }
    Add-GtaActionCard -Parent $pSis -X 846 -Y 24 -W 264 -H 172 -Titulo "Restaurar Drivers" -Sub "Reinstala os drivers do backup mais recente." -IconeTipo "TabSistema" -AccentColor $cNeonCyan -Acao {
        Start-DriversRestore
    }

    Select-GtaTab "Essenciais"

    $logTitle = New-Object System.Windows.Forms.Label; $logTitle.Text = "CONSOLE DE TAREFAS"; $logTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $logTitle.ForeColor = $cNeonCyan; $logTitle.AutoSize = $true; $logTitle.Location = New-Object System.Drawing.Point(24, 402); $form.Controls.Add($logTitle)
    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "Aguardando ação..."; $lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = $cTextMuted; $lblStatus.AutoSize = $true; $lblStatus.Location = New-Object System.Drawing.Point(205, 401); $form.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(24, 426); $progressBarBg.Size = New-Object System.Drawing.Size(1092, 8); $progressBarBg.BackColor = $cBgHeader; $form.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = $cNeonPink; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-150, 0); $progressPulse.Size = New-Object System.Drawing.Size(150, 8); $progressPulse.BackColor = $cNeonCyan; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -150
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) {
                $step = [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)
                $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + $step)
                Update-CustomProgress $global:progressVal
            }
            $progressPulse.Visible = $true; $global:pulsePos += 28
            if ($global:pulsePos -gt 1092) { $global:pulsePos = -150 }
            $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    })
    $animTimer.Start()

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(24, 442); $logContainer.Size = New-Object System.Drawing.Size(1092, 188); $logContainer.BackColor = $cBgHeader; $logContainer.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle; $form.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(10, 6); $logBox.Size = New-Object System.Drawing.Size(1054, 176); $logBox.BackColor = $cBgHeader; $logBox.ForeColor = $cTextLight; $logBox.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = [System.Windows.Forms.BorderStyle]::None; $logContainer.Controls.Add($logBox)

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(1072, 0); $customScrollBg.Size = New-Object System.Drawing.Size(18, 188); $customScrollBg.BackColor = $cBgPanel; $customScrollBg.Cursor = "Hand"; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(3, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 184); $customScrollThumb.BackColor = $cNeonCyan; $customScrollThumb.Cursor = "Hand"; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800
    $timer.Add_Tick({ Invoke-TickTarefas })
    $timer.Start()

    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "Encerrar Ferramenta"; $sair.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $sair.Size = New-Object System.Drawing.Size(170, 38); $sair.Location = New-Object System.Drawing.Point(24, 644); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cNeonPink; $sair.ForeColor = $cTextLight; $sair.Cursor = "Hand"; $sair.Add_Click({ $form.Close() }); $form.Controls.Add($sair)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair ao concluir"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(210, 665); $chkSair.ForeColor = $cTextMuted; $chkSair.Cursor = "Hand"; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $form.Controls.Add($chkSair)
    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar ao concluir"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(210, 643); $chkReiniciar.ForeColor = $cSunsetOrg; $chkReiniciar.Cursor = "Hand"; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $form.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar ao concluir"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(370, 643); $chkDesligar.ForeColor = $cNeonPink; $chkDesligar.Cursor = "Hand"; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $form.Controls.Add($chkDesligar)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Gerar relatório"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(322, 665); $chkRelatorio.ForeColor = $cNeonCyan; $chkRelatorio.Cursor = "Hand"; $form.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(427, 665); $chkTeste.ForeColor = $cNeonCyan; $chkTeste.Cursor = "Hand"; $form.Controls.Add($chkTeste)
    $watermark = New-Object System.Windows.Forms.Label; $watermark.Text = "Desenvolvido por: Elson (Criatividade E Tudo)"; $watermark.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $watermark.ForeColor = $cTextMuted; $watermark.AutoSize = $true; $watermark.Location = New-Object System.Drawing.Point(510, 655); $form.Controls.Add($watermark)
    $lblRuntimeGtaFooter = New-Object System.Windows.Forms.Label; $lblRuntimeGtaFooter.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeGtaFooter.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $lblRuntimeGtaFooter.ForeColor = $cSunsetOrg; $lblRuntimeGtaFooter.AutoSize = $true; $lblRuntimeGtaFooter.Location = New-Object System.Drawing.Point(785, 655); $form.Controls.Add($lblRuntimeGtaFooter)
    $versaoLabel = New-Object System.Windows.Forms.Label; $versaoLabel.Text = "$VersaoAtual • GTA 6"; $versaoLabel.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $versaoLabel.ForeColor = $cNeonCyan; $versaoLabel.AutoSize = $true; $versaoLabel.Location = New-Object System.Drawing.Point(1045, 655); $form.Controls.Add($versaoLabel)

    $UI = @{ ProgressWidth = 1092; LogLineMin = 14; ThumbMin = 26
        DlgBack = $cBgMain; DlgPanel = $cBgHeader; DlgBtn = $cBgPanel; DlgHover = [System.Drawing.Color]::FromArgb(40, 30, 55)
        DlgFore = $cTextLight; DlgMuted = $cTextMuted; DlgAccent = $cNeonPink
        BarStart = $cNeonPink; StatusBatch = $cNeonCyan; StatusSingle = $cNeonCyan
        StatusOk = $cNeonCyan; StatusErr = $cNeonPink; BarOk = $cNeonCyan; BarErr = $cNeonPink }
    $lblRuntime = $lblRuntimeGtaFooter
    $form.Show(); Update-CustomScroll
    Initialize-LogErroClique
    try {
        Start-Task "Papel de parede GTA 6" (Lote @((Passo 1 1 "Papel de parede GTA 6" ("Set-GtaWallpaper -Url '" + ([string]$GtaImagemUrl).Replace("'", "''") + "'") $true))) -Mudo -SemPersistir -AoFinalizar { param($tarefa) Invoke-FimWallpaper $tarefa; Invoke-ChecagemInicial }
    } catch { Invoke-ChecagemInicial }
    Reflow-Lojas $gtaStoreChecks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    $netTimer.Stop(); $netTimer.Dispose(); $animTimer.Stop(); $animTimer.Dispose(); $timer.Stop(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'COMPACT') {
    # =================================================================
    # MODO COMPACTO - leve para PC dual core (MODO ESCURO TOTAL)
    #  - sem splash, sem animacoes pesadas
    #  - barra de titulo, abas, progresso e console 100% escuros (padrao FULL)
    #  - todas as funcoes do modo FULL
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    Initialize-SafeWinForms
    [System.Windows.Forms.Application]::EnableVisualStyles()
    Add-Type -MemberDefinition $winApiCode -Namespace "WinAPI" -Name "Desktop" -ErrorAction SilentlyContinue

    $global:tasks = New-Object System.Collections.ArrayList
    $global:appStartTime = Get-Date
    $global:lastTaskDuration = ""
    $global:tickN = 0
    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0

    # Paleta Escura Total (Padrao FULL)
    $cBgMain     = [System.Drawing.Color]::FromArgb(24, 26, 33)
    $cBgDark     = [System.Drawing.Color]::FromArgb(15, 17, 22)
    $cPanelDark  = [System.Drawing.Color]::FromArgb(20, 22, 28)
    $cBtnDark    = [System.Drawing.Color]::FromArgb(45, 48, 58)
    $cBtnHover   = [System.Drawing.Color]::FromArgb(60, 65, 80)
    $cTextLight  = [System.Drawing.Color]::FromArgb(245, 248, 252)
    $cTextSub    = [System.Drawing.Color]::FromArgb(215, 224, 236)
    $cMute       = [System.Drawing.Color]::FromArgb(165, 180, 200)

    $cOk         = [System.Drawing.Color]::FromArgb(0, 255, 165)
    $cErr        = [System.Drawing.Color]::FromArgb(255, 90, 95)
    $cInfo       = [System.Drawing.Color]::FromArgb(0, 220, 255)
    $cWarn       = [System.Drawing.Color]::FromArgb(255, 205, 65)
    $cBlue       = [System.Drawing.Color]::FromArgb(0, 120, 215)
    $cBlueHover  = [System.Drawing.Color]::FromArgb(20, 140, 240)
    $cGreen      = [System.Drawing.Color]::FromArgb(50, 140, 90)
    $cGreenHover = [System.Drawing.Color]::FromArgb(70, 160, 110)
    $cRed        = [System.Drawing.Color]::FromArgb(180, 50, 60)

    # ---------------------------------------------------------------
    # Janela principal (sem borda branca nativa, barra escura padrao FULL)
    # ---------------------------------------------------------------
    $form = New-Object System.Windows.Forms.Form
    $form.Icon = [System.Drawing.SystemIcons]::Application
    $form.ShowIcon = $true
    $form.Text = "Assistente de Formatação Pro - Compacto ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(640, 595)
    $form.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen
    $form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $form.BackColor = $cBgMain
    $form.ForeColor = $cTextLight
    $form.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)

    # Barra de titulo escura (padrao FULL)
    $global:mouseOffset = $null
    $customTitleBar = New-Object System.Windows.Forms.Panel
    $customTitleBar.Location = New-Object System.Drawing.Point(0, 0)
    $customTitleBar.Size = New-Object System.Drawing.Size(640, 35)
    $customTitleBar.BackColor = $cBgDark
    $form.Controls.Add($customTitleBar)

    $customTitleBar.Add_MouseDown({ if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left) { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $customTitleBar.Add_MouseMove({
        if ($_.Button -eq [System.Windows.Forms.MouseButtons]::Left -and $global:mouseOffset) {
            $mousePos = [System.Windows.Forms.Control]::MousePosition
            $mousePos.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y)
            $form.Location = $mousePos
        }
    })

    $lblWindowTitle = New-Object System.Windows.Forms.Label
    $lblWindowTitle.Text = "  Assistente de Formatação Pro • Compacto ($VersaoAtual)"
    $lblWindowTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblWindowTitle.ForeColor = $cTextSub
    $lblWindowTitle.AutoSize = $true
    $lblWindowTitle.Location = New-Object System.Drawing.Point(6, 8)
    $customTitleBar.Controls.Add($lblWindowTitle)

    $btnClose = New-Object System.Windows.Forms.Button
    $btnClose.Text = "✕"
    $btnClose.Size = New-Object System.Drawing.Size(45, 35)
    $btnClose.Location = New-Object System.Drawing.Point(595, 0)
    $btnClose.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnClose.FlatAppearance.BorderSize = 0
    $btnClose.BackColor = $cBgDark
    $btnClose.ForeColor = $cTextSub
    $btnClose.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnClose.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(232, 17, 35); $this.ForeColor = [System.Drawing.Color]::White })
    $btnClose.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22); $this.ForeColor = [System.Drawing.Color]::FromArgb(215, 224, 236) })
    $btnClose.Add_Click({ $form.Close() })
    $customTitleBar.Controls.Add($btnClose)

    $btnMinimize = New-Object System.Windows.Forms.Button
    $btnMinimize.Text = "-"
    $btnMinimize.Size = New-Object System.Drawing.Size(45, 35)
    $btnMinimize.Location = New-Object System.Drawing.Point(550, 0)
    $btnMinimize.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnMinimize.FlatAppearance.BorderSize = 0
    $btnMinimize.BackColor = $cBgDark
    $btnMinimize.ForeColor = $cTextSub
    $btnMinimize.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnMinimize.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 70); $this.ForeColor = [System.Drawing.Color]::White })
    $btnMinimize.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(15, 17, 22); $this.ForeColor = [System.Drawing.Color]::FromArgb(215, 224, 236) })
    $btnMinimize.Add_Click({ $form.WindowState = [System.Windows.Forms.FormWindowState]::Minimized })
    $customTitleBar.Controls.Add($btnMinimize)

    # Tooltip escuro (padrao FULL, sem balao branco do Windows)
    $customToolTip = New-Object System.Windows.Forms.Panel
    $customToolTip.Size = New-Object System.Drawing.Size(310, 125)
    $customToolTip.BackColor = [System.Drawing.Color]::FromArgb(35, 39, 46)
    $customToolTip.Visible = $false
    $customToolTip.BorderStyle = [System.Windows.Forms.BorderStyle]::FixedSingle

    $toolTipLabel = New-Object System.Windows.Forms.Label
    $toolTipLabel.Location = New-Object System.Drawing.Point(8, 8)
    $toolTipLabel.Size = New-Object System.Drawing.Size(292, 108)
    $toolTipLabel.ForeColor = [System.Drawing.Color]::FromArgb(240, 244, 250)
    $toolTipLabel.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $customToolTip.Controls.Add($toolTipLabel)
    $form.Controls.Add($customToolTip)
    $customToolTip.BringToFront()

    # Faixa de status de rede + tempo
    $topStrip = New-Object System.Windows.Forms.Panel
    $topStrip.Location = New-Object System.Drawing.Point(0, 35)
    $topStrip.Size = New-Object System.Drawing.Size(640, 30)
    $topStrip.BackColor = $cPanelDark
    $form.Controls.Add($topStrip)

    $lblNetStatus = New-Object System.Windows.Forms.Label
    $lblNetStatus.Text = "Verificando conexão..."
    $lblNetStatus.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblNetStatus.ForeColor = $cMute
    $lblNetStatus.AutoSize = $true
    $lblNetStatus.Location = New-Object System.Drawing.Point(12, 7)
    $topStrip.Controls.Add($lblNetStatus)

    $lblRuntimeGuiFooter = New-Object System.Windows.Forms.Label
    $lblRuntimeGuiFooter.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"
    $lblRuntimeGuiFooter.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblRuntimeGuiFooter.ForeColor = $cInfo
    $lblRuntimeGuiFooter.Size = New-Object System.Drawing.Size(260, 18)
    $lblRuntimeGuiFooter.Location = New-Object System.Drawing.Point(368, 6)
    $lblRuntimeGuiFooter.TextAlign = [System.Drawing.ContentAlignment]::MiddleRight
    $topStrip.Controls.Add($lblRuntimeGuiFooter)

    function Update-NetworkStatus {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object {
                $_.OperationalStatus -eq [System.Net.NetworkInformation.OperationalStatus]::Up -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Loopback -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Tunnel -and
                $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth'
            }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Ethernet } | Select-Object -First 1
            $wifi = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Wireless80211 } | Select-Object -First 1
            if ($eth) {
                $mbps = [Math]::Round($eth.Speed / 1000000)
                $speedTxt = if ($mbps -ge 1000) { "$([Math]::Round($mbps / 1000, 1)) Gbps" } elseif ($mbps -gt 0) { "$mbps Mbps" } else { "Ativo" }
                $lblNetStatus.Text = "CABO ETHERNET • $speedTxt"
                $lblNetStatus.ForeColor = $cOk
            } elseif ($wifi) {
                $lblNetStatus.Text = "WI-FI ATIVO • Conecte o Cabo"
                $lblNetStatus.ForeColor = $cWarn
            } else {
                $lblNetStatus.Text = "SEM REDE • Cabo Desconectado"
                $lblNetStatus.ForeColor = $cErr
            }
        } catch { $lblNetStatus.Text = "Status de rede indisponível" }
    }

    # ---------------------------------------------------------------
    # Acoes (mesmas do modo FULL)
    # ---------------------------------------------------------------
    $actions = [ordered]@{
        "Instalar Google Chrome"     = { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
        "Instalar WinRAR"            = { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
        "Instalar MSI Afterburner"   = { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
        "Instalar Adobe Reader"      = { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
        "Instalar SumatraPDF"        = { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
        "Instalar Apenas o Office"   = { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
        "Somente Atalhos do Office"  = { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }
        "Kit Gamer" = {
            Start-Task "Kit Gamer" (Lote @(
                (Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),
                (Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),
                (Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),
                (Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),
                (Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),
                (Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),
                (Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),
                (Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")
            )) -total 8
        }
        "TUDO (Sem MSI e sem Office)" = {
            Start-Task "TUDO Sem MSI e sem Office" (Lote @(
                (Passo 1 3 "Chrome" (W "Google.Chrome")),
                (Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
                (Passo 3 3 "WinRAR" (W "RARLab.WinRAR"))
            )) -total 3
        }
        "INSTALAR TUDO (Sem MSI)" = {
            Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @(
                (Passo 1 4 "Chrome" (W "Google.Chrome")),
                (Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
                (Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),
                (Passo 4 4 "Office" "Install-OfficeDeployment")
            )) -total 4
        }
        "INSTALAR TUDO + Office" = {
            Start-Task "TUDO com Office" (Lote @(
                (Passo 1 5 "Chrome" (W "Google.Chrome")),
                (Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
                (Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),
                (Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),
                (Passo 5 5 "Office" "Install-OfficeDeployment")
            )) -total 5
        }
        "Atualizar Windows" = { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
        "Atualizar Drivers" = { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
        "Backup de Drivers" = { Start-DriversBackup }
        "Restaurar Drivers" = { Start-DriversRestore }
        "Windows AT" = { [void](Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru) }
        "Office AT"  = { [void](Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru) }
        "Desempenho Maximo"    = { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
        ".NET Framework 3.5"   = { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
        ".NET Desktop Runtime 8" = { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
        "Visual C++ Redist."   = { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
        "DirectX Runtimes"     = { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
        "App Oficial da GPU"   = { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }
    }

    $packageTooltips = @{
        "Kit Gamer"                   = "Otimização e Runtimes para Jogos:`n1. Desempenho Máximo de Energia`n2. MSI Afterburner`n3. .NET Desktop Runtime 8`n4. .NET Desktop Runtime 10`n5. Visual C++ Redistributable`n6. DirectX Runtimes`n7. App Oficial da GPU`n8. .NET Framework 3.5";
        "TUDO (Sem MSI e sem Office)" = "Instala: Google Chrome, Adobe Acrobat Reader e WinRAR";
        "INSTALAR TUDO (Sem MSI)"     = "Instala: Google Chrome, Adobe Acrobat Reader, WinRAR e Microsoft Office (com atalhos)";
        "INSTALAR TUDO + Office"      = "Instala: Google Chrome, Adobe Acrobat Reader, WinRAR, MSI Afterburner e Microsoft Office (com atalhos)";
        "Somente Atalhos do Office"   = "Não instala nada: só copia os atalhos do Office para a pasta Office 365 na Área de Trabalho.";
        "Instalar Apenas o Office"    = "Instala o Microsoft Office e copia os atalhos para a Área de Trabalho.";
        "Atualizar Windows"           = "Baixa e instala as atualizações pendentes do Windows Update.";
        "Atualizar Drivers"           = "Busca e instala drivers disponíveis via Windows Update.";
        "Backup de Drivers"           = "Exporta os drivers instalados para uma pasta (no pendrive do MENU.BAT) antes de formatar.";
        "Restaurar Drivers"           = "Reinstala os drivers do backup mais recente (pasta Backup_Drivers)."
    }

    $allCustomItems = [ordered]@{
        "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner")
        "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"
        "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"
        ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"
        "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"
        "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
        "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App")
        "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate"
    }

    # ---------------------------------------------------------------
    # Abas Escuras (sem TabControl nativo claro)
    # ---------------------------------------------------------------
    $tabHeader = New-Object System.Windows.Forms.Panel
    $tabHeader.Location = New-Object System.Drawing.Point(12, 73)
    $tabHeader.Size = New-Object System.Drawing.Size(616, 30)
    $tabHeader.BackColor = $cBgMain
    $form.Controls.Add($tabHeader)

    $tabBody = New-Object System.Windows.Forms.Panel
    $tabBody.Location = New-Object System.Drawing.Point(12, 103)
    $tabBody.Size = New-Object System.Drawing.Size(616, 222)
    $tabBody.BackColor = $cPanelDark
    $form.Controls.Add($tabBody)

    $compactPages = @{}
    $compactTabBtns = @{}
    $global:tabIndex = 0

    function Select-CompactTab([string]$titulo) {
        foreach ($k in $compactPages.Keys) {
            $ativo = ($k -eq $titulo)
            $compactPages[$k].Visible = $ativo
            $bt = $compactTabBtns[$k]
            if ($ativo) {
                $bt.BackColor = $cBlue
                $bt.ForeColor = [System.Drawing.Color]::White
            } else {
                $bt.BackColor = $cPanelDark
                $bt.ForeColor = $cMute
            }
        }
    }

    function New-TabFlow($titulo) {
        $idx = $global:tabIndex
        $global:tabIndex++

        $bt = New-Object System.Windows.Forms.Button
        $bt.Text = $titulo
        $bt.Size = New-Object System.Drawing.Size(101, 29)
        $bt.Location = New-Object System.Drawing.Point(($idx * 103), 1)
        $bt.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
        $bt.FlatAppearance.BorderSize = 0
        $bt.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
        $bt.BackColor = $cPanelDark
        $bt.ForeColor = $cMute
        $bt.Cursor = [System.Windows.Forms.Cursors]::Hand
        $bt.Tag = $titulo
        $bt.Add_Click({ Select-CompactTab $this.Tag })
        [void]$tabHeader.Controls.Add($bt)
        $compactTabBtns[$titulo] = $bt

        $fl = New-Object System.Windows.Forms.FlowLayoutPanel
        $fl.Dock = [System.Windows.Forms.DockStyle]::Fill
        $fl.FlowDirection = [System.Windows.Forms.FlowDirection]::LeftToRight
        $fl.WrapContents = $true
        $fl.BackColor = $cPanelDark
        $fl.ForeColor = $cTextLight
        $fl.Padding = New-Object System.Windows.Forms.Padding(10, 10, 0, 0)
        $fl.Visible = ($idx -eq 0)
        [void]$tabBody.Controls.Add($fl)
        $compactPages[$titulo] = $fl
        return $fl
    }

    function Add-Btn($parent, $texto, $acao, $dica, $largura = 193, $cor = $null, $corHover = $null) {
        $b = New-Object System.Windows.Forms.Button
        $b.Text = $texto
        $b.Size = New-Object System.Drawing.Size($largura, 36)
        $b.Margin = New-Object System.Windows.Forms.Padding(0, 0, 8, 8)
        $b.Cursor = [System.Windows.Forms.Cursors]::Hand
        $b.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
        $b.FlatAppearance.BorderSize = 0
        $b.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
        $bg = if ($cor) { $cor } else { $cBtnDark }
        $hv = if ($corHover) { $corHover } else { $cBtnHover }
        $b.BackColor = $bg
        $b.ForeColor = $cTextLight
        $b.Tag = @{ Acao = $acao; CorNormal = $bg; CorHover = $hv; Tip = $dica }
        if ($dica) {
            $b.Add_MouseEnter({
                $this.BackColor = $this.Tag.CorHover
                $toolTipLabel.Text = $this.Tag.Tip
                $pt = $form.PointToClient([System.Windows.Forms.Cursor]::Position)
                $tx = [Math]::Min($form.ClientSize.Width - $customToolTip.Width - 10, $pt.X + 12)
                $ty = [Math]::Min($form.ClientSize.Height - $customToolTip.Height - 10, $pt.Y + 14)
                $customToolTip.Location = New-Object System.Drawing.Point($tx, $ty)
                $customToolTip.Visible = $true; $customToolTip.BringToFront()
            })
            $b.Add_MouseLeave({ $this.BackColor = $this.Tag.CorNormal; $customToolTip.Visible = $false })
        } else {
            $b.Add_MouseEnter({ $this.BackColor = $this.Tag.CorHover })
            $b.Add_MouseLeave({ $this.BackColor = $this.Tag.CorNormal })
        }
        $b.Add_Click({ try { & $this.Tag.Acao } catch { [void][System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        [void]$parent.Controls.Add($b)
    }

    # ---- Aba 1: Programas
    $flProg = New-TabFlow "Programas"
    Add-Btn $flProg "Google Chrome"        $actions["Instalar Google Chrome"]   $null
    Add-Btn $flProg "WinRAR"               $actions["Instalar WinRAR"]          $null
    Add-Btn $flProg "MSI Afterburner"      $actions["Instalar MSI Afterburner"] $null
    Add-Btn $flProg "Adobe Acrobat Reader" $actions["Instalar Adobe Reader"]    $null
    Add-Btn $flProg "SumatraPDF (alternativa)" $actions["Instalar SumatraPDF"] "ALTERNATIVA ao Adobe Reader: leitor de PDF leve e gratuito (SumatraPDF)."
    Add-Btn $flProg "Microsoft Office"     $actions["Instalar Apenas o Office"] $packageTooltips["Instalar Apenas o Office"] 137
    Add-Btn $flProg "Atalhos"              $actions["Somente Atalhos do Office"] $packageTooltips["Somente Atalhos do Office"] 48

    # ---- Aba 2: Pacotes
    $flPac = New-TabFlow "Pacotes"
    Add-Btn $flPac "Kit Gamer"                   $actions["Kit Gamer"]                   $packageTooltips["Kit Gamer"]                   293 $cBlue $cBlueHover
    Add-Btn $flPac "INSTALAR TUDO + Office"      $actions["INSTALAR TUDO + Office"]      $packageTooltips["INSTALAR TUDO + Office"]      293 $cGreen $cGreenHover
    Add-Btn $flPac "INSTALAR TUDO (Sem MSI)"     $actions["INSTALAR TUDO (Sem MSI)"]     $packageTooltips["INSTALAR TUDO (Sem MSI)"]     293 $cGreen $cGreenHover
    Add-Btn $flPac "TUDO (Sem MSI e sem Office)" $actions["TUDO (Sem MSI e sem Office)"] $packageTooltips["TUDO (Sem MSI e sem Office)"] 293

    # ---- Aba 3: Gamer
    $flGam = New-TabFlow "Gamer"
    Add-Btn $flGam "Desempenho Máximo"      $actions["Desempenho Maximo"]       "Ativa o plano de energia de alto desempenho."
    Add-Btn $flGam ".NET Framework 3.5"     $actions[".NET Framework 3.5"]      "Ativa o .NET 3.5 (Windows Update ou mídia do Windows)."
    Add-Btn $flGam ".NET Desktop Runtime 8" $actions[".NET Desktop Runtime 8"]  $null
    Add-Btn $flGam "Visual C++ Redist."     $actions["Visual C++ Redist."]      $null
    Add-Btn $flGam "DirectX Runtimes"       $actions["DirectX Runtimes"]        $null
    Add-Btn $flGam "App Oficial da GPU"     $actions["App Oficial da GPU"]      "NVIDIA App, AMD Adrenalin ou Intel, conforme a placa de vídeo."

    # ---- Aba 4: Lojas
    $flLoj = New-TabFlow "Lojas"
    $storeItems = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $storeChecks = @()
    foreach ($sn in $storeItems.Keys) {
        $cb = New-Object System.Windows.Forms.CheckBox
        $cb.Text = $sn
        $cb.Tag = $storeItems[$sn]
        $cb.ForeColor = $cTextLight
        $cb.BackColor = $cPanelDark
        $cb.Cursor = [System.Windows.Forms.Cursors]::Hand
        $cb.Size = New-Object System.Drawing.Size(193, 28)
        $cb.Margin = New-Object System.Windows.Forms.Padding(0, 0, 8, 4)
        [void]$flLoj.Controls.Add($cb)
        $storeChecks += $cb
    }
    $cbAllLoj = New-Object System.Windows.Forms.CheckBox
    $cbAllLoj.Text = "Marcar / Desmarcar todas"
    $cbAllLoj.ForeColor = $cTextSub
    $cbAllLoj.BackColor = $cPanelDark
    $cbAllLoj.Cursor = [System.Windows.Forms.Cursors]::Hand
    $cbAllLoj.Size = New-Object System.Drawing.Size(293, 28)
    $cbAllLoj.Margin = New-Object System.Windows.Forms.Padding(0, 8, 8, 4)
    $cbAllLoj.Add_CheckedChanged({ foreach ($c in $storeChecks) { $c.Checked = $this.Checked } })
    [void]$flLoj.Controls.Add($cbAllLoj)
    Add-Btn $flLoj "Instalar lojas selecionadas" {
        $sel = @($storeChecks | Where-Object { $_.Checked })
        if ($sel.Count -eq 0) { [void][System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0
        foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    } $null 293 $cBlue $cBlueHover

    # ---- Aba 5: Sistema
    $flSis = New-TabFlow "Sistema"
    Add-Btn $flSis "Windows AT"        $actions["Windows AT"]        "Ativação do Windows"
    Add-Btn $flSis "Office AT"         $actions["Office AT"]         "Ativação do Office (Ohook)"
    Add-Btn $flSis "Atualizar Windows" $actions["Atualizar Windows"] $packageTooltips["Atualizar Windows"]
    Add-Btn $flSis "Atualizar Drivers" $actions["Atualizar Drivers"] $packageTooltips["Atualizar Drivers"]
    Add-Btn $flSis "Backup de Drivers" $actions["Backup de Drivers"] $packageTooltips["Backup de Drivers"]
    Add-Btn $flSis "Restaurar Drivers" $actions["Restaurar Drivers"] $packageTooltips["Restaurar Drivers"]

    # ---- Aba 6: Personalizada
    $flPer = New-TabFlow "Personalizada"
    $clb = New-Object System.Windows.Forms.CheckedListBox
    $clb.CheckOnClick = $true
    $clb.MultiColumn = $true
    $clb.ColumnWidth = 195
    $clb.IntegralHeight = $false
    $clb.BorderStyle = [System.Windows.Forms.BorderStyle]::None
    $clb.BackColor = $cBgDark
    $clb.ForeColor = $cTextLight
    $clb.Size = New-Object System.Drawing.Size(596, 148)
    $clb.Margin = New-Object System.Windows.Forms.Padding(0, 0, 0, 8)
    foreach ($k in $allCustomItems.Keys) { [void]$clb.Items.Add($k) }
    [void]$flPer.Controls.Add($clb)
    Add-Btn $flPer "Marcar / Desmarcar todos" {
        $marcar = ($clb.CheckedItems.Count -lt $clb.Items.Count)
        for ($i = 0; $i -lt $clb.Items.Count; $i++) { $clb.SetItemChecked($i, $marcar) }
    } $null 293
    Add-Btn $flPer "Instalar selecionados" {
        $sel = @($clb.CheckedItems)
        if ($sel.Count -eq 0) { [void][System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }
        $passos = @(); $i = 0
        foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$c" $allCustomItems["$c"] }
        Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count
    } $null 293 $cBlue $cBlueHover

    Select-CompactTab "Programas"

    # ---------------------------------------------------------------
    # Status + Barra de progresso escura (padrao FULL, nada branco) + Log escuro
    # ---------------------------------------------------------------
    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = "Aguardando ação..."
    $lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
    $lblStatus.ForeColor = $cTextSub
    $lblStatus.AutoSize = $true
    $lblStatus.Location = New-Object System.Drawing.Point(12, 333)
    $form.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel
    $progressBarBg.Location = New-Object System.Drawing.Point(12, 356)
    $progressBarBg.Size = New-Object System.Drawing.Size(616, 8)
    $progressBarBg.BackColor = $cBgDark
    $form.Controls.Add($progressBarBg)

    $progressBarFill = New-Object System.Windows.Forms.Panel
    $progressBarFill.Location = New-Object System.Drawing.Point(0, 0)
    $progressBarFill.Size = New-Object System.Drawing.Size(0, 8)
    $progressBarFill.BackColor = [System.Drawing.Color]::FromArgb(0, 150, 240)
    $progressBarBg.Controls.Add($progressBarFill)

    $logContainer = New-Object System.Windows.Forms.Panel
    $logContainer.Location = New-Object System.Drawing.Point(12, 372)
    $logContainer.Size = New-Object System.Drawing.Size(616, 172)
    $logContainer.BackColor = $cBgDark
    $form.Controls.Add($logContainer)

    $logBox = New-Object System.Windows.Forms.TextBox
    $logBox.Multiline = $true
    $logBox.ReadOnly = $true
    $logBox.WordWrap = $true
    $logBox.ScrollBars = "None"
    $logBox.MaxLength = 2000000
    $logBox.Location = New-Object System.Drawing.Point(8, 6)
    $logBox.Size = New-Object System.Drawing.Size(584, 160)
    $logBox.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold)
    $logBox.BackColor = $cBgDark
    $logBox.ForeColor = [System.Drawing.Color]::FromArgb(235, 240, 248)
    $logBox.BorderStyle = [System.Windows.Forms.BorderStyle]::None
    $logContainer.Controls.Add($logBox)

    $customScrollBg = New-Object System.Windows.Forms.Panel
    $customScrollBg.Location = New-Object System.Drawing.Point(598, 0)
    $customScrollBg.Size = New-Object System.Drawing.Size(18, 172)
    $customScrollBg.BackColor = [System.Drawing.Color]::FromArgb(26, 30, 40)
    $customScrollBg.Cursor = [System.Windows.Forms.Cursors]::Hand
    $logContainer.Controls.Add($customScrollBg)

    $customScrollThumb = New-Object System.Windows.Forms.Panel
    $customScrollThumb.Location = New-Object System.Drawing.Point(3, 2)
    $customScrollThumb.Size = New-Object System.Drawing.Size(12, 168)
    $customScrollThumb.BackColor = [System.Drawing.Color]::FromArgb(75, 85, 105)
    $customScrollThumb.Cursor = [System.Windows.Forms.Cursors]::Hand
    $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    # ---------------------------------------------------------------
    # Rodape escuro (padrao FULL)
    # ---------------------------------------------------------------
    $footer = New-Object System.Windows.Forms.Panel
    $footer.Location = New-Object System.Drawing.Point(0, 552)
    $footer.Size = New-Object System.Drawing.Size(640, 43)
    $footer.BackColor = $cBgDark
    $form.Controls.Add($footer)

    $lblAoConcluir = New-Object System.Windows.Forms.Label
    $lblAoConcluir.Text = "Ao concluir:"
    $lblAoConcluir.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblAoConcluir.ForeColor = $cMute
    $lblAoConcluir.AutoSize = $true
    $lblAoConcluir.Location = New-Object System.Drawing.Point(12, 13)
    $footer.Controls.Add($lblAoConcluir)

    $chkReiniciar = New-Object System.Windows.Forms.CheckBox
    $chkReiniciar.Text = "Reiniciar"
    $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $chkReiniciar.ForeColor = [System.Drawing.Color]::FromArgb(255, 190, 90)
    $chkReiniciar.AutoSize = $true
    $chkReiniciar.Cursor = [System.Windows.Forms.Cursors]::Hand
    $chkReiniciar.Location = New-Object System.Drawing.Point(94, 11)
    $footer.Controls.Add($chkReiniciar)

    $chkDesligar = New-Object System.Windows.Forms.CheckBox
    $chkDesligar.Text = "Desligar"
    $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $chkDesligar.ForeColor = [System.Drawing.Color]::FromArgb(255, 110, 110)
    $chkDesligar.AutoSize = $true
    $chkDesligar.Cursor = [System.Windows.Forms.Cursors]::Hand
    $chkDesligar.Location = New-Object System.Drawing.Point(178, 11)
    $footer.Controls.Add($chkDesligar)

    $chkSair = New-Object System.Windows.Forms.CheckBox
    $chkSair.Text = "Sair"
    $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $chkSair.ForeColor = $cTextSub
    $chkSair.AutoSize = $true
    $chkSair.Cursor = [System.Windows.Forms.Cursors]::Hand
    $chkSair.Location = New-Object System.Drawing.Point(258, 11)
    $footer.Controls.Add($chkSair)

    $chkRelatorio = New-Object System.Windows.Forms.CheckBox
    $chkRelatorio.Text = "Relatório"
    $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $chkRelatorio.ForeColor = $cTextSub
    $chkRelatorio.AutoSize = $true
    $chkRelatorio.Cursor = [System.Windows.Forms.Cursors]::Hand
    $chkRelatorio.Location = New-Object System.Drawing.Point(305, 11)
    $footer.Controls.Add($chkRelatorio)

    $chkTeste = New-Object System.Windows.Forms.CheckBox
    $chkTeste.Text = "Teste"
    $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $chkTeste.ForeColor = $cTextSub
    $chkTeste.AutoSize = $true
    $chkTeste.Cursor = [System.Windows.Forms.Cursors]::Hand
    $chkTeste.Location = New-Object System.Drawing.Point(388, 11)
    $footer.Controls.Add($chkTeste)

    $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } })
    $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } })
    $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } })

    $versaoLabel = New-Object System.Windows.Forms.Label
    $versaoLabel.Text = $VersaoAtual
    $versaoLabel.ForeColor = $cInfo
    $versaoLabel.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $versaoLabel.AutoSize = $true
    $versaoLabel.Location = New-Object System.Drawing.Point(480, 13)
    $footer.Controls.Add($versaoLabel)

    $btnSair = New-Object System.Windows.Forms.Button
    $btnSair.Text = "Encerrar"
    $btnSair.Size = New-Object System.Drawing.Size(90, 29)
    $btnSair.Location = New-Object System.Drawing.Point(538, 7)
    $btnSair.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $btnSair.FlatAppearance.BorderSize = 0
    $btnSair.BackColor = $cRed
    $btnSair.ForeColor = [System.Drawing.Color]::White
    $btnSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold)
    $btnSair.Cursor = [System.Windows.Forms.Cursors]::Hand
    $btnSair.Add_Click({ $form.Close() })
    $footer.Controls.Add($btnSair)

    # ---------------------------------------------------------------
    # Leitura das tarefas em andamento (um unico timer de 1 segundo)
    # ---------------------------------------------------------------
    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 1000
    $timer.Add_Tick({ Invoke-TickTarefas })

    $form.Add_FormClosed({ try { $timer.Stop() } catch {} })
    Update-NetworkStatus
    $UI = @{ ProgressWidth = 616; LogLineMin = 13; ThumbMin = 24
        DlgBack = $cBgMain; DlgPanel = $cBgDark; DlgBtn = $cBtnDark; DlgHover = $cBtnHover
        DlgFore = $cTextLight; DlgMuted = $cMute; DlgAccent = $cInfo
        BarStart = [System.Drawing.Color]::FromArgb(0, 150, 240); StatusBatch = $cInfo; StatusSingle = $cInfo
        StatusOk = $cOk; StatusErr = $cErr; BarOk = [System.Drawing.Color]::FromArgb(0, 210, 130); BarErr = [System.Drawing.Color]::FromArgb(220, 65, 75) }
    $lblRuntime = $lblRuntimeGuiFooter
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    Log "Pronto. Escolha uma aba e clique no que deseja instalar."
    $timer.Start()
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    try { $timer.Dispose(); $form.Dispose() } catch {}

} elseif ($ModoExecucao -eq 'CYBER') {
    # =================================================================
    # MODO 4: NEXUS-OS // INTERFACE FUTURISTA HUD
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    # Telemetria nativa ultra-rapida (CPU e RAM sem travar a interface)
    if (-not ('CyberTelemetry' -as [type])) {
        try {
            Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;

public static class CyberTelemetry {
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Auto)]
    private class MEMORYSTATUSEX {
        public uint dwLength = (uint)Marshal.SizeOf(typeof(MEMORYSTATUSEX));
        public uint dwMemoryLoad;
        public ulong ullTotalPhys;
        public ulong ullAvailPhys;
        public ulong ullTotalPageFile;
        public ulong ullAvailPageFile;
        public ulong ullTotalVirtual;
        public ulong ullAvailVirtual;
        public ulong ullAvailExtendedVirtual;
    }

    [DllImport("kernel32.dll", CharSet = CharSet.Auto, SetLastError = true)]
    [return: MarshalAs(UnmanagedType.Bool)]
    private static extern bool GlobalMemoryStatusEx([In, Out] MEMORYSTATUSEX lpBuffer);

    [DllImport("kernel32.dll", SetLastError = true)]
    private static extern bool GetSystemTimes(out long idleTime, out long kernelTime, out long userTime);

    private static long _prevIdle = 0, _prevKernel = 0, _prevUser = 0;

    public static double[] GetMemoryInfo() {
        MEMORYSTATUSEX m = new MEMORYSTATUSEX();
        if (GlobalMemoryStatusEx(m)) {
            double totalGb = m.ullTotalPhys / (1024.0 * 1024.0 * 1024.0);
            double usedGb = (m.ullTotalPhys - m.ullAvailPhys) / (1024.0 * 1024.0 * 1024.0);
            return new double[] { m.dwMemoryLoad, usedGb, totalGb };
        }
        return new double[] { 0, 0, 0 };
    }

    public static int GetCpuUsage() {
        long idle, kernel, user;
        if (!GetSystemTimes(out idle, out kernel, out user)) return 0;
        long dIdle = idle - _prevIdle;
        long dKernel = kernel - _prevKernel;
        long dUser = user - _prevUser;
        _prevIdle = idle; _prevKernel = kernel; _prevUser = user;
        long total = dKernel + dUser;
        if (total <= 0) return 0;
        int pct = (int)Math.Round(((total - dIdle) * 100.0) / total);
        return Math.Max(0, Math.Min(100, pct));
    }
}
'@
        } catch {}
    }

    # Paleta Cyber HUD
    $cVoid       = [System.Drawing.Color]::FromArgb(7, 10, 17)
    $cHudTop     = [System.Drawing.Color]::FromArgb(11, 16, 28)
    $cPanel      = [System.Drawing.Color]::FromArgb(14, 21, 36)
    $cCard       = [System.Drawing.Color]::FromArgb(19, 28, 48)
    $cCardHover  = [System.Drawing.Color]::FromArgb(27, 41, 70)
    $cCyan       = [System.Drawing.Color]::FromArgb(0, 240, 255)
    $cViolet     = [System.Drawing.Color]::FromArgb(168, 85, 247)
    $cEmerald    = [System.Drawing.Color]::FromArgb(16, 255, 150)
    $cAmber      = [System.Drawing.Color]::FromArgb(255, 184, 0)
    $cCrimson    = [System.Drawing.Color]::FromArgb(255, 42, 109)
    $cTxtMain    = [System.Drawing.Color]::FromArgb(238, 246, 255)
    $cTxtSub     = [System.Drawing.Color]::FromArgb(148, 172, 204)
    $cGridLine   = [System.Drawing.Color]::FromArgb(28, 42, 68)

    # Desenho vetorial GDI+ dos emblemas futuristas
    function New-CyberIcon {
        param([string]$Tipo, [int]$W = 36, [int]$H = 36, [System.Drawing.Color]$Cor)
        $bmp = New-Object System.Drawing.Bitmap($W, $H)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $g.Clear([System.Drawing.Color]::Transparent)
        $pen = New-Object System.Drawing.Pen($Cor, 2.0)
        $br = New-Object System.Drawing.SolidBrush($Cor)
        $cx = [int]($W / 2); $cy = [int]($H / 2)

        switch ($Tipo) {
            "Core" {
                $pts = [System.Drawing.Point[]]@(
                    (New-Object System.Drawing.Point($cx, 3)),
                    (New-Object System.Drawing.Point(($W - 4), [int]($H * 0.28))),
                    (New-Object System.Drawing.Point(($W - 4), [int]($H * 0.72))),
                    (New-Object System.Drawing.Point($cx, ($H - 3))),
                    (New-Object System.Drawing.Point(4, [int]($H * 0.72))),
                    (New-Object System.Drawing.Point(4, [int]($H * 0.28)))
                )
                $g.DrawPolygon($pen, $pts)
                $g.FillEllipse($br, ($cx - 5), ($cy - 5), 10, 10)
            }
            "Bolt" {
                $pts = [System.Drawing.Point[]]@(
                    (New-Object System.Drawing.Point(($cx + 2), 4)),
                    (New-Object System.Drawing.Point(($cx - 7), ($cy + 2))),
                    (New-Object System.Drawing.Point(($cx - 1), ($cy + 2))),
                    (New-Object System.Drawing.Point(($cx - 3), ($H - 4))),
                    (New-Object System.Drawing.Point(($cx + 7), ($cy - 2))),
                    (New-Object System.Drawing.Point(($cx + 1), ($cy - 2)))
                )
                $g.FillPolygon($br, $pts)
            }
            "Chip" {
                $g.DrawRectangle($pen, 9, 9, ($W - 18), ($H - 18))
                $g.FillRectangle($br, 13, 13, ($W - 26), ($H - 26))
                foreach ($o in @(12, 18, 24)) {
                    if ($o -lt ($W - 8)) {
                        $g.DrawLine($pen, $o, 4, $o, 9)
                        $g.DrawLine($pen, $o, ($H - 9), $o, ($H - 4))
                        $g.DrawLine($pen, 4, $o, 9, $o)
                        $g.DrawLine($pen, ($W - 9), $o, ($W - 4), $o)
                    }
                }
            }
            "Key" {
                $g.DrawEllipse($pen, 5, 11, 12, 12)
                $g.DrawLine($pen, 17, 17, 30, 17)
                $g.DrawLine($pen, 26, 17, 26, 23)
                $g.DrawLine($pen, 30, 17, 30, 22)
            }
            "Shield" {
                $pts = [System.Drawing.Point[]]@(
                    (New-Object System.Drawing.Point($cx, 4)),
                    (New-Object System.Drawing.Point(($W - 6), 9)),
                    (New-Object System.Drawing.Point(($W - 7), 20)),
                    (New-Object System.Drawing.Point($cx, ($H - 4))),
                    (New-Object System.Drawing.Point(7, 20)),
                    (New-Object System.Drawing.Point(6, 9))
                )
                $g.DrawPolygon($pen, $pts)
                $g.DrawLine($pen, ($cx - 4), $cy, ($cx - 1), ($cy + 4))
                $g.DrawLine($pen, ($cx - 1), ($cy + 4), ($cx + 6), ($cy - 4))
            }
        }
        $pen.Dispose(); $br.Dispose(); $g.Dispose()
        return $bmp
    }

    # Splash HUD Futurista
    $splashCyber = New-Object System.Windows.Forms.Form
    $splashCyber.ClientSize = New-Object System.Drawing.Size(500, 240)
    $splashCyber.StartPosition = "CenterScreen"
    $splashCyber.FormBorderStyle = "None"
    $splashCyber.BackColor = $cVoid
    $splashCyber.Opacity = 0.0
    $splashCyber.Add_Paint({
        $g = $_.Graphics
        $pCyan = New-Object System.Drawing.Pen($cCyan, 2)
        $g.DrawLine($pCyan, 0, 0, 40, 0); $g.DrawLine($pCyan, 0, 0, 0, 40)
        $g.DrawLine($pCyan, 460, 0, 499, 0); $g.DrawLine($pCyan, 499, 0, 499, 40)
        $g.DrawLine($pCyan, 0, 239, 40, 239); $g.DrawLine($pCyan, 0, 200, 0, 239)
        $g.DrawLine($pCyan, 460, 239, 499, 239); $g.DrawLine($pCyan, 499, 200, 499, 239)
        $pCyan.Dispose()
    })

    $picSplashCore = New-Object System.Windows.Forms.PictureBox
    $picSplashCore.Size = New-Object System.Drawing.Size(64, 64)
    $picSplashCore.Location = New-Object System.Drawing.Point(218, 22)
    $picSplashCore.Image = New-CyberIcon -Tipo "Core" -W 64 -H 64 -Cor $cCyan
    $splashCyber.Controls.Add($picSplashCore)

    $lblSp1 = New-Object System.Windows.Forms.Label
    $lblSp1.Text = "NEXUS-OS // AMBIENTE QUÂNTICO"
    $lblSp1.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold)
    $lblSp1.ForeColor = $cCyan
    $lblSp1.TextAlign = "MiddleCenter"
    $lblSp1.Size = New-Object System.Drawing.Size(460, 26)
    $lblSp1.Location = New-Object System.Drawing.Point(20, 96)
    $splashCyber.Controls.Add($lblSp1)

    $lblSp2 = New-Object System.Windows.Forms.Label
    $lblSp2.Text = "SINCRONIZANDO TELEMETRIA E MÓDULOS DE AUTOMAÇÃO..."
    $lblSp2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblSp2.ForeColor = $cTxtSub
    $lblSp2.TextAlign = "MiddleCenter"
    $lblSp2.Size = New-Object System.Drawing.Size(460, 20)
    $lblSp2.Location = New-Object System.Drawing.Point(20, 128)
    $splashCyber.Controls.Add($lblSp2)

    $lblSp3 = New-Object System.Windows.Forms.Label
    $lblSp3.Text = "ELSON (CRIATIVIDADE E TUDO) • BUILD $VersaoAtual"
    $lblSp3.Font = New-Object System.Drawing.Font("Consolas", 8, [System.Drawing.FontStyle]::Bold)
    $lblSp3.ForeColor = $cViolet
    $lblSp3.TextAlign = "MiddleCenter"
    $lblSp3.Size = New-Object System.Drawing.Size(460, 18)
    $lblSp3.Location = New-Object System.Drawing.Point(20, 152)
    $splashCyber.Controls.Add($lblSp3)

    $spBarBg = New-Object System.Windows.Forms.Panel
    $spBarBg.Location = New-Object System.Drawing.Point(50, 188)
    $spBarBg.Size = New-Object System.Drawing.Size(400, 6)
    $spBarBg.BackColor = $cCard
    $splashCyber.Controls.Add($spBarBg)

    $spBarFill = New-Object System.Windows.Forms.Panel
    $spBarFill.Location = New-Object System.Drawing.Point(0, 0)
    $spBarFill.Size = New-Object System.Drawing.Size(0, 6)
    $spBarFill.BackColor = $cCyan
    $spBarBg.Controls.Add($spBarFill)

    $spTimer = New-Object System.Windows.Forms.Timer
    $spTimer.Interval = 20
    $global:spStep = 0
    $spTimer.Add_Tick({
        $global:spStep++
        if ($splashCyber.Opacity -lt 1.0) { $splashCyber.Opacity = [Math]::Min(1.0, $splashCyber.Opacity + 0.12) }
        $spBarFill.Width = [int]([Math]::Min(1.0, ($global:spStep / 45.0)) * 400)
        if ($global:spStep -ge 45) { $spTimer.Stop(); $splashCyber.Close() }
    })
    $splashCyber.Add_Shown({ $spTimer.Start() })
    [void]$splashCyber.ShowDialog()
    $spTimer.Dispose(); $splashCyber.Dispose()

    # Janela Principal Nexus OS
    $form = New-Object System.Windows.Forms.Form
    $form.Icon = [System.Drawing.SystemIcons]::Application
    $form.Text = "NEXUS-OS // Assistente de Formatação ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1160, 710)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = "None"
    $form.BackColor = $cVoid
    $form.ForeColor = $cTxtMain
    $form.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)

    # Barra Superior Customizada
    $global:mouseOffset = $null
    $titleBar = New-Object System.Windows.Forms.Panel
    $titleBar.Location = New-Object System.Drawing.Point(0, 0)
    $titleBar.Size = New-Object System.Drawing.Size(1160, 34)
    $titleBar.BackColor = [System.Drawing.Color]::FromArgb(4, 6, 11)
    $form.Controls.Add($titleBar)

    $titleBar.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $titleBar.Add_MouseMove({
        if ($_.Button -eq "Left" -and $global:mouseOffset) {
            $pos = [System.Windows.Forms.Control]::MousePosition
            $pos.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y)
            $form.Location = $pos
        }
    })

    $lblTopTitle = New-Object System.Windows.Forms.Label
    $lblTopTitle.Text = "  ◈ NEXUS-OS // ASSISTENTE DE FORMATAÇÃO QUANTUM ($VersaoAtual)"
    $lblTopTitle.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
    $lblTopTitle.ForeColor = $cCyan
    $lblTopTitle.AutoSize = $true
    $lblTopTitle.Location = New-Object System.Drawing.Point(8, 9)
    $titleBar.Controls.Add($lblTopTitle)

    $btnClose = New-Object System.Windows.Forms.Button
    $btnClose.Text = "✕"; $btnClose.Size = New-Object System.Drawing.Size(44, 34); $btnClose.Location = New-Object System.Drawing.Point(1116, 0)
    $btnClose.FlatStyle = "Flat"; $btnClose.FlatAppearance.BorderSize = 0; $btnClose.BackColor = $titleBar.BackColor; $btnClose.ForeColor = $cTxtMain; $btnClose.Cursor = "Hand"
    $btnClose.Add_MouseEnter({ $this.BackColor = $cCrimson })
    $btnClose.Add_MouseLeave({ $this.BackColor = $titleBar.BackColor })
    $btnClose.Add_Click({ $form.Close() })
    $titleBar.Controls.Add($btnClose)

    $btnMin = New-Object System.Windows.Forms.Button
    $btnMin.Text = "—"; $btnMin.Size = New-Object System.Drawing.Size(44, 34); $btnMin.Location = New-Object System.Drawing.Point(1072, 0)
    $btnMin.FlatStyle = "Flat"; $btnMin.FlatAppearance.BorderSize = 0; $btnMin.BackColor = $titleBar.BackColor; $btnMin.ForeColor = $cTxtMain; $btnMin.Cursor = "Hand"
    $btnMin.Add_MouseEnter({ $this.BackColor = $cCard })
    $btnMin.Add_MouseLeave({ $this.BackColor = $titleBar.BackColor })
    $btnMin.Add_Click({ $form.WindowState = "Minimized" })
    $titleBar.Controls.Add($btnMin)

    # Header HUD com Telemetria Viva (CPU / RAM / Rede)
    $hudHeader = New-Object System.Windows.Forms.Panel
    $hudHeader.Location = New-Object System.Drawing.Point(0, 34)
    $hudHeader.Size = New-Object System.Drawing.Size(1160, 78)
    $hudHeader.BackColor = $cHudTop
    $form.Controls.Add($hudHeader)

    $picReactor = New-Object System.Windows.Forms.PictureBox
    $picReactor.Location = New-Object System.Drawing.Point(20, 13)
    $picReactor.Size = New-Object System.Drawing.Size(52, 52)
    $picReactor.Image = New-CyberIcon -Tipo "Core" -W 52 -H 52 -Cor $cCyan
    $hudHeader.Controls.Add($picReactor)

    $lblHudMain = New-Object System.Windows.Forms.Label
    $lblHudMain.Text = "NEXUS-OS // AUTO-DEPLOY"
    $lblHudMain.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
    $lblHudMain.ForeColor = $cTxtMain
    $lblHudMain.AutoSize = $true
    $lblHudMain.Location = New-Object System.Drawing.Point(82, 12)
    $hudHeader.Controls.Add($lblHudMain)

    $lblHudSub = New-Object System.Windows.Forms.Label
    $lblHudSub.Text = "MODO FUTURISTA • ELSON (CRIATIVIDADE E TUDO)"
    $lblHudSub.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblHudSub.ForeColor = $cViolet
    $lblHudSub.AutoSize = $true
    $lblHudSub.Location = New-Object System.Drawing.Point(84, 42)
    $hudHeader.Controls.Add($lblHudSub)

    # Card Telemetria CPU
    $cpuCard = New-Object System.Windows.Forms.Panel
    $cpuCard.Location = New-Object System.Drawing.Point(455, 12)
    $cpuCard.Size = New-Object System.Drawing.Size(185, 54)
    $cpuCard.BackColor = $cPanel
    $cpuCard.BorderStyle = "FixedSingle"
    $hudHeader.Controls.Add($cpuCard)

    $lblCpuTitle = New-Object System.Windows.Forms.Label
    $lblCpuTitle.Text = "NÚCLEO CPU // CARGA"
    $lblCpuTitle.Font = New-Object System.Drawing.Font("Consolas", 7.5, [System.Drawing.FontStyle]::Bold)
    $lblCpuTitle.ForeColor = $cTxtSub
    $lblCpuTitle.AutoSize = $true
    $lblCpuTitle.Location = New-Object System.Drawing.Point(8, 6)
    $cpuCard.Controls.Add($lblCpuTitle)

    $lblCpuVal = New-Object System.Windows.Forms.Label
    $lblCpuVal.Text = "0%"
    $lblCpuVal.Font = New-Object System.Drawing.Font("Consolas", 11, [System.Drawing.FontStyle]::Bold)
    $lblCpuVal.ForeColor = $cCyan
    $lblCpuVal.AutoSize = $true
    $lblCpuVal.Location = New-Object System.Drawing.Point(8, 22)
    $cpuCard.Controls.Add($lblCpuVal)

    $cpuBarBg = New-Object System.Windows.Forms.Panel; $cpuBarBg.Location = New-Object System.Drawing.Point(8, 44); $cpuBarBg.Size = New-Object System.Drawing.Size(167, 4); $cpuBarBg.BackColor = $cVoid; $cpuCard.Controls.Add($cpuBarBg)
    $cpuBarFill = New-Object System.Windows.Forms.Panel; $cpuBarFill.Location = New-Object System.Drawing.Point(0, 0); $cpuBarFill.Size = New-Object System.Drawing.Size(10, 4); $cpuBarFill.BackColor = $cCyan; $cpuBarBg.Controls.Add($cpuBarFill)

    # Card Telemetria RAM
    $ramCard = New-Object System.Windows.Forms.Panel
    $ramCard.Location = New-Object System.Drawing.Point(650, 12)
    $ramCard.Size = New-Object System.Drawing.Size(195, 54)
    $ramCard.BackColor = $cPanel
    $ramCard.BorderStyle = "FixedSingle"
    $hudHeader.Controls.Add($ramCard)

    $lblRamTitle = New-Object System.Windows.Forms.Label
    $lblRamTitle.Text = "MEMÓRIA // ALOCAÇÃO"
    $lblRamTitle.Font = New-Object System.Drawing.Font("Consolas", 7.5, [System.Drawing.FontStyle]::Bold)
    $lblRamTitle.ForeColor = $cTxtSub
    $lblRamTitle.AutoSize = $true
    $lblRamTitle.Location = New-Object System.Drawing.Point(8, 6)
    $ramCard.Controls.Add($lblRamTitle)

    $lblRamVal = New-Object System.Windows.Forms.Label
    $lblRamVal.Text = "0.0 / 0.0 GB"
    $lblRamVal.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold)
    $lblRamVal.ForeColor = $cViolet
    $lblRamVal.AutoSize = $true
    $lblRamVal.Location = New-Object System.Drawing.Point(8, 23)
    $ramCard.Controls.Add($lblRamVal)

    $ramBarBg = New-Object System.Windows.Forms.Panel; $ramBarBg.Location = New-Object System.Drawing.Point(8, 44); $ramBarBg.Size = New-Object System.Drawing.Size(177, 4); $ramBarBg.BackColor = $cVoid; $ramCard.Controls.Add($ramBarBg)
    $ramBarFill = New-Object System.Windows.Forms.Panel; $ramBarFill.Location = New-Object System.Drawing.Point(0, 0); $ramBarFill.Size = New-Object System.Drawing.Size(10, 4); $ramBarFill.BackColor = $cViolet; $ramBarBg.Controls.Add($ramBarFill)

    # Card Rede + SO
    $netHudCard = New-Object System.Windows.Forms.Panel
    $netHudCard.Location = New-Object System.Drawing.Point(855, 12)
    $netHudCard.Size = New-Object System.Drawing.Size(289, 54)
    $netHudCard.BackColor = $cPanel
    $netHudCard.BorderStyle = "FixedSingle"
    $hudHeader.Controls.Add($netHudCard)

    $lblOsHud = New-Object System.Windows.Forms.Label
    $lblOsHud.Text = "$WinNome // BUILD $WinBuild"
    $lblOsHud.Font = New-Object System.Drawing.Font("Consolas", 8, [System.Drawing.FontStyle]::Bold)
    $lblOsHud.ForeColor = $cTxtSub
    $lblOsHud.AutoSize = $true
    $lblOsHud.Location = New-Object System.Drawing.Point(10, 7)
    $netHudCard.Controls.Add($lblOsHud)

    $lblNetStatus = New-Object System.Windows.Forms.Label
    $lblNetStatus.Text = "VERIFICANDO REDE..."
    $lblNetStatus.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
    $lblNetStatus.ForeColor = $cEmerald
    $lblNetStatus.AutoSize = $true
    $lblNetStatus.Location = New-Object System.Drawing.Point(10, 27)
    $netHudCard.Controls.Add($lblNetStatus)

    function Update-NetworkStatus {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object {
                $_.OperationalStatus -eq [System.Net.NetworkInformation.OperationalStatus]::Up -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Loopback -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Tunnel -and
                $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth'
            }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Ethernet } | Select-Object -First 1
            $wifi = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Wireless80211 } | Select-Object -First 1
            if ($eth) {
                $mbps = [Math]::Round($eth.Speed / 1000000)
                $spd = if ($mbps -ge 1000) { "$([Math]::Round($mbps / 1000, 1)) Gbps" } elseif ($mbps -gt 0) { "$mbps Mbps" } else { "ONLINE" }
                $lblNetStatus.Text = "● ETHERNET • $spd"
                $lblNetStatus.ForeColor = $cEmerald
            } elseif ($wifi) {
                $lblNetStatus.Text = "▲ WI-FI • CONECTE O CABO"
                $lblNetStatus.ForeColor = $cAmber
            } else {
                $lblNetStatus.Text = "✕ OFFLINE • SEM REDE"
                $lblNetStatus.ForeColor = $cCrimson
            }
        } catch { $lblNetStatus.Text = "REDE INDISPONÍVEL" }
    }

    function Update-CyberTelemetry {
        try {
            $cpu = [CyberTelemetry]::GetCpuUsage()
            $lblCpuVal.Text = "$cpu%"
            $cpuBarFill.Width = [Math]::Max(4, [int](($cpu / 100.0) * 167))
            $cpuBarFill.BackColor = if ($cpu -gt 85) { $cCrimson } elseif ($cpu -gt 60) { $cAmber } else { $cCyan }

            $mem = [CyberTelemetry]::GetMemoryInfo()
            $pct = [int]$mem[0]
            $lblRamVal.Text = ("{0:N1}/{1:N0}GB ({2}%)" -f $mem[1], $mem[2], $pct)
            $ramBarFill.Width = [Math]::Max(4, [int](($pct / 100.0) * 177))
        } catch {}
    }
    Update-NetworkStatus
    Update-CyberTelemetry

    # Faixa Neon Gradiente abaixo do Header
    $neonStrip = New-Object System.Windows.Forms.Panel
    $neonStrip.Location = New-Object System.Drawing.Point(0, 112)
    $neonStrip.Size = New-Object System.Drawing.Size(1160, 2)
    $neonStrip.Add_Paint({
        $br = New-Object System.Drawing.Drawing2D.LinearGradientBrush($this.ClientRectangle, $cCyan, $cViolet, 0.0)
        $_.Graphics.FillRectangle($br, $this.ClientRectangle)
        $br.Dispose()
    })
    $form.Controls.Add($neonStrip)

    # Barra Lateral Esquerda (Navigation Command Rail)
    $navRail = New-Object System.Windows.Forms.Panel
    $navRail.Location = New-Object System.Drawing.Point(16, 126)
    $navRail.Size = New-Object System.Drawing.Size(220, 286)
    $navRail.BackColor = $cPanel
    $navRail.BorderStyle = "FixedSingle"
    $form.Controls.Add($navRail)

    $cyberViews = @{}
    $cyberNavBtns = @{}
    $cyberNavBars = @{}

    function Select-CyberView([string]$Key) {
        foreach ($k in $cyberViews.Keys) {
            $active = ($k -eq $Key)
            $cyberViews[$k].Visible = $active
            $cyberNavBars[$k].Visible = $active
            if ($active) {
                $cyberNavBtns[$k].BackColor = $cCardHover
                $cyberNavBtns[$k].ForeColor = $cCyan
            } else {
                $cyberNavBtns[$k].BackColor = $cPanel
                $cyberNavBtns[$k].ForeColor = $cTxtSub
            }
        }
    }

    $navItems = @(
        @{ Key = "Nucleo";  Label = "01 // NÚCLEO RÁPIDO"; Y = 10 },
        @{ Key = "Apps";    Label = "02 // SOFTWARES";     Y = 64 },
        @{ Key = "Gamer";   Label = "03 // KIT GAMER";     Y = 118 },
        @{ Key = "Lojas";   Label = "04 // LAUNCHERS";     Y = 172 },
        @{ Key = "Sistema"; Label = "05 // SISTEMA & HUD"; Y = 226 }
    )

    foreach ($ni in $navItems) {
        $btnN = New-Object System.Windows.Forms.Button
        $btnN.Text = "   " + $ni.Label
        $btnN.Location = New-Object System.Drawing.Point(6, $ni.Y)
        $btnN.Size = New-Object System.Drawing.Size(206, 48)
        $btnN.FlatStyle = "Flat"; $btnN.FlatAppearance.BorderSize = 0
        $btnN.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold)
        $btnN.TextAlign = "MiddleLeft"
        $btnN.Cursor = "Hand"
        $btnN.Tag = $ni.Key
        $btnN.Add_Click({ Select-CyberView $this.Tag })
        $navRail.Controls.Add($btnN)
        $cyberNavBtns[$ni.Key] = $btnN

        $indBar = New-Object System.Windows.Forms.Panel
        $indBar.Location = New-Object System.Drawing.Point(0, 6)
        $indBar.Size = New-Object System.Drawing.Size(4, 36)
        $indBar.BackColor = $cCyan
        $indBar.Visible = $false
        $btnN.Controls.Add($indBar)
        $cyberNavBars[$ni.Key] = $indBar

        # Viewport com cantoneiras HUD
        $vp = New-Object System.Windows.Forms.Panel
        $vp.Location = New-Object System.Drawing.Point(248, 126)
        $vp.Size = New-Object System.Drawing.Size(896, 286)
        $vp.BackColor = $cPanel
        $vp.Visible = $false
        $vp.Add_Paint({
            $g = $_.Graphics
            $p1 = New-Object System.Drawing.Pen($cCyan, 2)
            $p2 = New-Object System.Drawing.Pen($cGridLine, 1)
            $g.DrawRectangle($p2, 0, 0, ($this.Width - 1), ($this.Height - 1))
            # Cantos chanfrados HUD
            $g.DrawLine($p1, 0, 0, 22, 0); $g.DrawLine($p1, 0, 0, 0, 22)
            $g.DrawLine($p1, ($this.Width - 23), 0, ($this.Width - 1), 0); $g.DrawLine($p1, ($this.Width - 1), 0, ($this.Width - 1), 22)
            $g.DrawLine($p1, 0, ($this.Height - 1), 22, ($this.Height - 1)); $g.DrawLine($p1, 0, ($this.Height - 23), 0, ($this.Height - 1))
            $g.DrawLine($p1, ($this.Width - 23), ($this.Height - 1), ($this.Width - 1), ($this.Height - 1)); $g.DrawLine($p1, ($this.Width - 1), ($this.Height - 23), ($this.Width - 1), ($this.Height - 1))
            $p1.Dispose(); $p2.Dispose()
        })
        $form.Controls.Add($vp)
        $cyberViews[$ni.Key] = $vp
    }

    function Add-CyberCard {
        param($Parent, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$Titulo, [string]$Desc, [string]$Icone, [System.Drawing.Color]$Cor, [scriptblock]$Acao)
        $c = New-Object System.Windows.Forms.Panel
        $c.Location = New-Object System.Drawing.Point($X, $Y)
        $c.Size = New-Object System.Drawing.Size($W, $H)
        $c.BackColor = $cCard
        $c.Cursor = "Hand"
        $c.Tag = @{ Acao = $Acao; Cor = $Cor }

        $topBar = New-Object System.Windows.Forms.Panel
        $topBar.Location = New-Object System.Drawing.Point(0, 0)
        $topBar.Size = New-Object System.Drawing.Size($W, 3)
        $topBar.BackColor = $Cor
        $c.Controls.Add($topBar)

        $showIcon = ($W -ge 160)
        $tx = 12
        if ($showIcon) {
            $pic = New-Object System.Windows.Forms.PictureBox
            $pic.Location = New-Object System.Drawing.Point(12, [int](($H - 34) / 2))
            $pic.Size = New-Object System.Drawing.Size(34, 34)
            $pic.Image = New-CyberIcon -Tipo $Icone -W 34 -H 34 -Cor $Cor
            $pic.Enabled = $false
            $c.Controls.Add($pic)
            $tx = 54
        }

        $lblT = New-Object System.Windows.Forms.Label
        $lblT.Text = $Titulo
        $lblT.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
        $lblT.ForeColor = $cTxtMain
        $lblT.Location = New-Object System.Drawing.Point($tx, 12)
        $lblT.Size = New-Object System.Drawing.Size(($W - $tx - 10), 22)
        $lblT.Cursor = "Hand"
        $c.Controls.Add($lblT)

        $lblD = New-Object System.Windows.Forms.Label
        $lblD.Text = $Desc
        $lblD.Font = New-Object System.Drawing.Font("Segoe UI", 8.5)
        $lblD.ForeColor = $cTxtSub
        $lblD.Location = New-Object System.Drawing.Point($tx, 36)
        $lblD.Size = New-Object System.Drawing.Size(($W - $tx - 10), ($H - 44))
        $lblD.Cursor = "Hand"
        $c.Controls.Add($lblD)

        $enter = { $this.BackColor = $cCardHover }
        $leave = { if (-not $this.ClientRectangle.Contains($this.PointToClient([System.Windows.Forms.Cursor]::Position))) { $this.BackColor = $cCard } }
        $click = { try { & $this.Tag.Acao } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } }

        $c.Add_MouseEnter($enter); $c.Add_MouseLeave($leave); $c.Add_Click($click)
        foreach ($sub in @($lblT, $lblD)) {
            $sub.Add_MouseEnter({ $this.Parent.BackColor = $cCardHover })
            $sub.Add_MouseLeave({ $p = $this.Parent; if (-not $p.ClientRectangle.Contains($p.PointToClient([System.Windows.Forms.Cursor]::Position))) { $p.BackColor = $cCard } })
            $sub.Add_Click({ try { & $this.Parent.Tag.Acao } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        }
        $Parent.Controls.Add($c)
    }

    function Add-SectionHeader($Parent, [string]$Texto) {
        $l = New-Object System.Windows.Forms.Label
        $l.Text = $Texto
        $l.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
        $l.ForeColor = $cCyan
        $l.AutoSize = $true
        $l.Location = New-Object System.Drawing.Point(18, 12)
        $Parent.Controls.Add($l)
    }

    # --- VIEW 01: NÚCLEO RÁPIDO ---
    $vNuc = $cyberViews["Nucleo"]
    Add-SectionHeader $vNuc "// IMPLANTAÇÃO AUTOMATIZADA EM LOTE & ATIVAÇÃO"
    Add-CyberCard -Parent $vNuc -X 18 -Y 40 -W 422 -H 108 -Titulo "INSTALAR TUDO + OFFICE 365" -Desc "Chrome • Adobe Reader • WinRAR • MSI Afterburner • Office + Atalhos" -Icone "Bolt" -Cor $cCyan -Acao {
        Start-Task "TUDO com Office" (Lote @(
            (Passo 1 5 "Chrome" (W "Google.Chrome")),
            (Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 5 5 "Office" "Install-OfficeDeployment")
        )) -total 5
    }
    Add-CyberCard -Parent $vNuc -X 456 -Y 40 -W 422 -H 108 -Titulo "INSTALAR TUDO (SEM MSI)" -Desc "Chrome • Adobe Reader • WinRAR • Office 365 + Atalhos" -Icone "Shield" -Cor $cEmerald -Acao {
        Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @(
            (Passo 1 4 "Chrome" (W "Google.Chrome")),
            (Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 4 "Office" "Install-OfficeDeployment")
        )) -total 4
    }
    Add-CyberCard -Parent $vNuc -X 18 -Y 160 -W 276 -H 108 -Titulo "PACOTE ESSENCIAL" -Desc "Chrome • Acrobat Reader • WinRAR (Sem MSI e sem Office)" -Icone "Chip" -Cor $cViolet -Acao {
        Start-Task "TUDO Sem MSI e sem Office" (Lote @(
            (Passo 1 3 "Chrome" (W "Google.Chrome")),
            (Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 3 "WinRAR" (W "RARLab.WinRAR"))
        )) -total 3
    }
    Add-CyberCard -Parent $vNuc -X 310 -Y 160 -W 276 -H 108 -Titulo "KIT GAMER COMPLETO (8x)" -Desc "Energia Máxima • Afterburner • .NET 8/10/3.5 • VC++ • DirectX • GPU" -Icone "Bolt" -Cor $cCyan -Acao {
        Start-Task "Kit Gamer" (Lote @(
            (Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),
            (Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),
            (Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),
            (Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),
            (Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),
            (Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),
            (Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")
        )) -total 8
    }
    Add-CyberCard -Parent $vNuc -X 602 -Y 160 -W 132 -H 108 -Titulo "WINDOWS AT" -Desc "Ativação Digital do Windows" -Icone "Key" -Cor $cAmber -Acao {
        Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru
    }
    Add-CyberCard -Parent $vNuc -X 746 -Y 160 -W 132 -H 108 -Titulo "OFFICE AT" -Desc "Ativação Ohook do Office 365" -Icone "Key" -Cor $cCrimson -Acao {
        Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru
    }

    # --- VIEW 02: SOFTWARES INDIVIDUAIS ---
    $vApp = $cyberViews["Apps"]
    Add-SectionHeader $vApp "// MÓDULOS DE APLICATIVOS INDIVIDUAIS"
    Add-CyberCard -Parent $vApp -X 18 -Y 40 -W 276 -H 108 -Titulo "GOOGLE CHROME" -Desc "Navegador + Fixação automática na Barra de Tarefas" -Icone "Core" -Cor $cCyan -Acao { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-CyberCard -Parent $vApp -X 310 -Y 40 -W 276 -H 108 -Titulo "WINRAR + LICENÇA" -Desc "Compactador 64-bit com registro automático" -Icone "Chip" -Cor $cAmber -Acao { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-CyberCard -Parent $vApp -X 602 -Y 40 -W 276 -H 108 -Titulo "MSI AFTERBURNER" -Desc "Telemetria em tempo real e controle de GPU" -Icone "Bolt" -Cor $cViolet -Acao { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-CyberCard -Parent $vApp -X 18 -Y 160 -W 276 -H 108 -Titulo "ADOBE ACROBAT READER" -Desc "Leitor padrão de documentos PDF 64-bit" -Icone "Shield" -Cor $cCrimson -Acao { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-CyberCard -Parent $vApp -X 310 -Y 160 -W 276 -H 108 -Titulo "SUMATRA PDF (LEVE)" -Desc "Alternativa ultrarrápida ao Adobe Reader" -Icone "Bolt" -Cor $cEmerald -Acao { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-CyberCard -Parent $vApp -X 602 -Y 160 -W 182 -H 108 -Titulo "MICROSOFT OFFICE" -Desc "Instala Office 365 + Atalhos" -Icone "Core" -Cor $cCyan -Acao { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-CyberCard -Parent $vApp -X 792 -Y 160 -W 86 -H 108 -Titulo "ATALHOS" -Desc "Pasta Office 365 no Desktop" -Icone "Key" -Cor $cEmerald -Acao { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    # --- VIEW 03: KIT GAMER & RUNTIMES ---
    $vGam = $cyberViews["Gamer"]
    Add-SectionHeader $vGam "// SUBSISTEMA GAMER & BIBLIOTECAS DE EXECUÇÃO"
    Add-CyberCard -Parent $vGam -X 18 -Y 40 -W 276 -H 108 -Titulo "DESEMPENHO MÁXIMO" -Desc "Ativa plano de energia oculto de latência mínima" -Icone "Bolt" -Cor $cCyan -Acao { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-CyberCard -Parent $vGam -X 310 -Y 40 -W 276 -H 108 -Titulo "VISUAL C++ REDIST. AIO" -Desc "Pacotes x64 e x86 (2015-2022) para jogos" -Icone "Chip" -Cor $cViolet -Acao { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-CyberCard -Parent $vGam -X 602 -Y 40 -W 276 -H 108 -Titulo "DIRECTX RUNTIMES" -Desc "Bibliotecas gráficas DirectX completas" -Icone "Core" -Cor $cEmerald -Acao { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-CyberCard -Parent $vGam -X 18 -Y 160 -W 276 -H 108 -Titulo ".NET DESKTOP RUNTIME 8" -Desc "Runtime moderno para aplicativos Windows" -Icone "Chip" -Cor $cCyan -Acao { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-CyberCard -Parent $vGam -X 310 -Y 160 -W 276 -H 108 -Titulo ".NET FRAMEWORK 3.5" -Desc "Ativação via DISM / Windows Update / Mídia" -Icone "Shield" -Cor $cAmber -Acao { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-CyberCard -Parent $vGam -X 602 -Y 160 -W 276 -H 108 -Titulo "APP OFICIAL DA GPU" -Desc "Detecta NVIDIA, AMD ou Intel automaticamente" -Icone "Bolt" -Cor $cViolet -Acao { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    # --- VIEW 04: LAUNCHERS DE JOGOS ---
    $vLoj = $cyberViews["Lojas"]
    Add-SectionHeader $vLoj "// MATRIZ DE LAUNCHERS E PLATAFORMAS DE JOGOS"
    $storeItems = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $cyberStoreChecks = @()
    $si = 0
    foreach ($sn in $storeItems.Keys) {
        $si++; $colS = ($si - 1) % 3; $rowS = [Math]::Floor(($si - 1) / 3)
        $chkS = New-Object System.Windows.Forms.CheckBox
        $chkS.Text = "  $sn"
        $chkS.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
        $chkS.ForeColor = $cTxtMain
        $chkS.BackColor = $cCard
        $chkS.Padding = New-Object System.Windows.Forms.Padding(14, 0, 0, 0)
        $chkS.Size = New-Object System.Drawing.Size(276, 62)
        $chkS.Location = New-Object System.Drawing.Point((18 + ($colS * 292)), (44 + ($rowS * 76)))
        $chkS.Tag = $storeItems[$sn]
        $chkS.Cursor = "Hand"
        $cyberStoreChecks += $chkS
        $vLoj.Controls.Add($chkS)
    }

    $chkAllCyberStores = New-Object System.Windows.Forms.CheckBox
    $chkAllCyberStores.Text = "Marcar / Desmarcar Todas as Lojas"
    $chkAllCyberStores.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
    $chkAllCyberStores.ForeColor = $cCyan
    $chkAllCyberStores.AutoSize = $true
    $chkAllCyberStores.Location = New-Object System.Drawing.Point(22, 224)
    $chkAllCyberStores.Cursor = "Hand"
    $chkAllCyberStores.Add_CheckedChanged({ foreach ($c in $cyberStoreChecks) { $c.Checked = $this.Checked } })
    $vLoj.Controls.Add($chkAllCyberStores)

    $btnRunCyberStores = New-Object System.Windows.Forms.Button
    $btnRunCyberStores.Text = "INICIAR INSTALAÇÃO DAS LOJAS SELECIONADAS"
    $btnRunCyberStores.Size = New-Object System.Drawing.Size(554, 46)
    $btnRunCyberStores.Location = New-Object System.Drawing.Point(324, 212)
    $btnRunCyberStores.FlatStyle = "Flat"; $btnRunCyberStores.FlatAppearance.BorderSize = 0
    $btnRunCyberStores.BackColor = $cCyan; $btnRunCyberStores.ForeColor = $cVoid
    $btnRunCyberStores.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
    $btnRunCyberStores.Cursor = "Hand"
    $btnRunCyberStores.Add_Click({
        $sel = @($cyberStoreChecks | Where-Object { $_.Checked })
        if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0
        foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $vLoj.Controls.Add($btnRunCyberStores)

    # --- VIEW 05: SISTEMA, DRIVERS & MATRIZ PERSONALIZADA ---
    $vSis = $cyberViews["Sistema"]
    Add-SectionHeader $vSis "// MANUTENÇÃO DO SISTEMA, DRIVERS & SELEÇÃO TOTAL"
    Add-CyberCard -Parent $vSis -X 18 -Y 40 -W 204 -H 116 -Titulo "WINDOWS UPDATE" -Desc "Baixa e instala atualizações do SO" -Icone "Shield" -Cor $cCyan -Acao { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-CyberCard -Parent $vSis -X 236 -Y 40 -W 204 -H 116 -Titulo "DRIVERS UPDATE" -Desc "Atualiza drivers via Windows Update" -Icone "Chip" -Cor $cViolet -Acao { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-CyberCard -Parent $vSis -X 454 -Y 40 -W 204 -H 116 -Titulo "BACKUP DRIVERS" -Desc "Exporta drivers antes de formatar" -Icone "Core" -Cor $cEmerald -Acao { Start-DriversBackup }
    Add-CyberCard -Parent $vSis -X 672 -Y 40 -W 206 -H 116 -Titulo "RESTAURAR DRIVERS" -Desc "Reinstala drivers do backup" -Icone "Bolt" -Cor $cAmber -Acao { Start-DriversRestore }

    Add-CyberCard -Parent $vSis -X 18 -Y 170 -W 860 -H 96 -Titulo "ABRIR MATRIZ DE INSTALAÇÃO PERSONALIZADA TOTAL (21 MÓDULOS)" -Desc "Selecione exatamente quais programas, runtimes, lojas ou atualizações deseja enfileirar em uma única execução." -Icone "Core" -Cor $cCyan -Acao {
        $modalPC = New-Object System.Windows.Forms.Form; $modalPC.ClientSize = New-Object System.Drawing.Size(470, 540); $modalPC.StartPosition = "CenterParent"; $modalPC.FormBorderStyle = "None"; $modalPC.BackColor = $cVoid; $modalPC.ForeColor = $cTxtMain
        $btnCMPC = New-Object System.Windows.Forms.Button; $btnCMPC.Text = "✕"; $btnCMPC.Size = New-Object System.Drawing.Size(42, 32); $btnCMPC.Location = New-Object System.Drawing.Point(428, 0); $btnCMPC.FlatStyle = "Flat"; $btnCMPC.FlatAppearance.BorderSize = 0; $btnCMPC.ForeColor = $cTxtMain; $btnCMPC.Add_Click({ $modalPC.Close() }); $modalPC.Controls.Add($btnCMPC)
        $lblMTPC = New-Object System.Windows.Forms.Label; $lblMTPC.Text = "◈ MATRIZ PERSONALIZADA TOTAL:"; $lblMTPC.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $lblMTPC.ForeColor = $cCyan; $lblMTPC.AutoSize = $true; $lblMTPC.Location = New-Object System.Drawing.Point(18, 14); $modalPC.Controls.Add($lblMTPC)
        $allCustomItems = [ordered]@{
            "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner")
            "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"
            "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"
            ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"
            "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"
            "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
            "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App")
            "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate"
        }
        $checkBoxesPC = @(); $idxPC = 0
        foreach ($in in $allCustomItems.Keys) {
            $idxPC++; $colI = ($idxPC - 1) % 2; $rowI = [Math]::Floor(($idxPC - 1) / 2)
            $chkPC = New-Object System.Windows.Forms.CheckBox; $chkPC.Text = $in; $chkPC.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkPC.ForeColor = $cTxtMain; $chkPC.Size = New-Object System.Drawing.Size(205, 28); $chkPC.Location = New-Object System.Drawing.Point((22 + ($colI * 220)), (52 + ($rowI * 36))); $chkPC.Tag = $allCustomItems[$in]
            $checkBoxesPC += $chkPC; $modalPC.Controls.Add($chkPC)
        }
        $chkAllPC = New-Object System.Windows.Forms.CheckBox; $chkAllPC.Text = "Marcar / Desmarcar Todos"; $chkAllPC.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkAllPC.AutoSize = $true; $chkAllPC.Location = New-Object System.Drawing.Point(255, 444); $chkAllPC.ForeColor = $cViolet; $chkAllPC.Add_CheckedChanged({ foreach ($c in $checkBoxesPC) { $c.Checked = $this.Checked } }); $modalPC.Controls.Add($chkAllPC)
        $btnOkPC = New-Object System.Windows.Forms.Button; $btnOkPC.Text = "EXECUTAR MÓDULOS SELECIONADOS"; $btnOkPC.Size = New-Object System.Drawing.Size(420, 44); $btnOkPC.Location = New-Object System.Drawing.Point(25, 478); $btnOkPC.FlatStyle = "Flat"; $btnOkPC.FlatAppearance.BorderSize = 0; $btnOkPC.BackColor = $cCyan; $btnOkPC.ForeColor = $cVoid; $btnOkPC.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
        $btnOkPC.Add_Click({
            $sel = @($checkBoxesPC | Where-Object { $_.Checked })
            if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }
            $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }
            $modalPC.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count
        })
        $modalPC.Controls.Add($btnOkPC); [void]$modalPC.ShowDialog($form); $modalPC.Dispose()
    }

    Select-CyberView "Nucleo"

    # Console Terminal & Barra de Progresso
    $lblTermTag = New-Object System.Windows.Forms.Label; $lblTermTag.Text = "TERMINAL DE TELEMETRIA //"; $lblTermTag.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblTermTag.ForeColor = $cCyan; $lblTermTag.AutoSize = $true; $lblTermTag.Location = New-Object System.Drawing.Point(16, 424); $form.Controls.Add($lblTermTag)
    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "Sistema pronto. Aguardando comando..."; $lblStatus.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = $cTxtSub; $lblStatus.AutoSize = $true; $lblStatus.Location = New-Object System.Drawing.Point(215, 423); $form.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(16, 448); $progressBarBg.Size = New-Object System.Drawing.Size(1128, 8); $progressBarBg.BackColor = $cCard; $form.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = $cCyan; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-150, 0); $progressPulse.Size = New-Object System.Drawing.Size(150, 8); $progressPulse.BackColor = $cEmerald; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -150
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) {
                $step = [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)
                $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + $step)
                Update-CustomProgress $global:progressVal
            }
            $progressPulse.Visible = $true; $global:pulsePos += 30
            if ($global:pulsePos -gt 1128) { $global:pulsePos = -150 }
            $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    })
    $animTimer.Start()

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(16, 464); $logContainer.Size = New-Object System.Drawing.Size(1128, 188); $logContainer.BackColor = [System.Drawing.Color]::FromArgb(4, 7, 13); $logContainer.BorderStyle = "FixedSingle"; $form.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(10, 6); $logBox.Size = New-Object System.Drawing.Size(1090, 174); $logBox.BackColor = $logContainer.BackColor; $logBox.ForeColor = $cEmerald; $logBox.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = "None"; $logContainer.Controls.Add($logBox)

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(1108, 0); $customScrollBg.Size = New-Object System.Drawing.Size(18, 188); $customScrollBg.BackColor = $cPanel; $customScrollBg.Cursor = "Hand"; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(3, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 182); $customScrollThumb.BackColor = $cCyan; $customScrollThumb.Cursor = "Hand"; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    # Timer Principal (Tarefas + Telemetria)
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2000
    $netTimer.Add_Tick({ Update-NetworkStatus; Update-CyberTelemetry })
    $netTimer.Start()

    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800
    $timer.Add_Tick({ Invoke-TickTarefas })
    $timer.Start()

    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    # Rodape de Controle
    $footer = New-Object System.Windows.Forms.Panel; $footer.Location = New-Object System.Drawing.Point(0, 662); $footer.Size = New-Object System.Drawing.Size(1160, 48); $footer.BackColor = [System.Drawing.Color]::FromArgb(4, 6, 11); $form.Controls.Add($footer)

    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "ENCERRAR"; $sair.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $sair.Size = New-Object System.Drawing.Size(136, 34); $sair.Location = New-Object System.Drawing.Point(16, 7); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cCrimson; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Cursor = "Hand"; $sair.Add_Click({ $form.Close() }); $footer.Controls.Add($sair)

    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(168, 15); $chkReiniciar.ForeColor = $cAmber; $chkReiniciar.Cursor = "Hand"; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $footer.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(258, 15); $chkDesligar.ForeColor = $cCrimson; $chkDesligar.Cursor = "Hand"; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $footer.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(344, 15); $chkSair.ForeColor = $cTxtMain; $chkSair.Cursor = "Hand"; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $footer.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Relatório"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(406, 15); $chkRelatorio.ForeColor = $cCyan; $chkRelatorio.Cursor = "Hand"; $footer.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(496, 15); $chkTeste.ForeColor = $cViolet; $chkTeste.Cursor = "Hand"; $footer.Controls.Add($chkTeste)

    $lblRuntimeCyber = New-Object System.Windows.Forms.Label; $lblRuntimeCyber.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeCyber.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblRuntimeCyber.ForeColor = $cCyan; $lblRuntimeCyber.AutoSize = $true; $lblRuntimeCyber.Location = New-Object System.Drawing.Point(610, 16); $footer.Controls.Add($lblRuntimeCyber)
    $lblVerCyber = New-Object System.Windows.Forms.Label; $lblVerCyber.Text = "NEXUS HUD • $VersaoAtual"; $lblVerCyber.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblVerCyber.ForeColor = $cViolet; $lblVerCyber.AutoSize = $true; $lblVerCyber.Location = New-Object System.Drawing.Point(995, 16); $footer.Controls.Add($lblVerCyber)

    $UI = @{
        ProgressWidth = 1128; LogLineMin = 14; ThumbMin = 26
        DlgBack = $cVoid; DlgPanel = $cPanel; DlgBtn = $cCard; DlgHover = $cCardHover
        DlgFore = $cTxtMain; DlgMuted = $cTxtSub; DlgAccent = $cCyan
        BarStart = $cCyan; StatusBatch = $cCyan; StatusSingle = $cCyan
        StatusOk = $cEmerald; StatusErr = $cCrimson; BarOk = $cEmerald; BarErr = $cCrimson
    }
    $lblRuntime = $lblRuntimeCyber
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    Reflow-Lojas $cyberStoreChecks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    $netTimer.Stop(); $netTimer.Dispose(); $animTimer.Stop(); $animTimer.Dispose(); $timer.Stop(); $timer.Dispose(); $form.Dispose()
} elseif ($ModoExecucao -eq 'PS2') {
    # =================================================================
    # MODO 5: PS2 MATRIX // ARQUITETURA MEMORY CARD 5 TORRES SIMULTANEAS
    # Layout exclusivo:
    # - Topo-Esquerda: Logo vetorial PS2 Towers + Checkboxes + Timers
    # - Topo-Direita: Console de Log no TOPO + Barra de Progresso
    # - Centro: 5 Torres Verticais simultaneas (Sem abas! Tudo visivel)
    # - Base: Dock Memory Card ([X] Tudo | [△] Erros | [○] Sair)
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $cBg     = [System.Drawing.Color]::FromArgb(4, 7, 18)
    $cTop    = [System.Drawing.Color]::FromArgb(7, 12, 30)
    $cTower  = [System.Drawing.Color]::FromArgb(9, 16, 40)
    $cBlock  = [System.Drawing.Color]::FromArgb(14, 26, 62)
    $cHover  = [System.Drawing.Color]::FromArgb(24, 48, 110)
    $cBorder = [System.Drawing.Color]::FromArgb(36, 84, 172)
    $cCyan   = [System.Drawing.Color]::FromArgb(0, 210, 255)
    $cIce    = [System.Drawing.Color]::FromArgb(148, 224, 255)
    $cOk     = [System.Drawing.Color]::FromArgb(52, 211, 153)
    $cWarn   = [System.Drawing.Color]::FromArgb(251, 191, 36)
    $cErr    = [System.Drawing.Color]::FromArgb(244, 63, 94)
    $cText   = [System.Drawing.Color]::FromArgb(238, 245, 255)
    $cMuted  = [System.Drawing.Color]::FromArgb(138, 172, 224)

    # Splash PS2 Crystal Towers
    $splash = New-Object System.Windows.Forms.Form
    $splash.ClientSize = New-Object System.Drawing.Size(480, 240); $splash.StartPosition = "CenterScreen"; $splash.FormBorderStyle = "None"; $splash.BackColor = $cBg; $splash.Opacity = 0.0
    $global:ps2Sp = 0
    $splash.Add_Paint({
        $g = $_.Graphics; $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias; $st = $global:ps2Sp
        $rng = New-Object System.Random(2002)
        for ($i = 0; $i -lt 18; $i++) {
            $tx = 18 + ($i * 25); $th = $rng.Next(45, 145); $tw = 16
            $ty = 195 - $th - [int]([Math]::Sin(($st * 0.16) + $i) * 7)
            $rT = New-Object System.Drawing.Rectangle($tx, $ty, $tw, $th)
            $lg = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rT, [System.Drawing.Color]::FromArgb(170, 0, 210, 255), [System.Drawing.Color]::FromArgb(20, 8, 24, 70), 90.0)
            $g.FillRectangle($lg, $rT); $lg.Dispose()
        }
        $pF = New-Object System.Drawing.Pen($cCyan, 1.5); $g.DrawRectangle($pF, 0, 0, 479, 239); $pF.Dispose()
    })
    $lSp1 = New-Object System.Windows.Forms.Label; $lSp1.Text = "PS2 MATRIX // SYSTEM BROWSER"; $lSp1.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold); $lSp1.ForeColor = $cText; $lSp1.BackColor = [System.Drawing.Color]::Transparent; $lSp1.TextAlign = "MiddleCenter"; $lSp1.Size = New-Object System.Drawing.Size(440, 28); $lSp1.Location = New-Object System.Drawing.Point(20, 150); $splash.Controls.Add($lSp1)
    $lSp2 = New-Object System.Windows.Forms.Label; $lSp2.Text = "ARQUITETURA 5 TORRES SIMULTÂNEAS • ELSON ($VersaoAtual)"; $lSp2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lSp2.ForeColor = $cCyan; $lSp2.BackColor = [System.Drawing.Color]::Transparent; $lSp2.TextAlign = "MiddleCenter"; $lSp2.Size = New-Object System.Drawing.Size(440, 20); $lSp2.Location = New-Object System.Drawing.Point(20, 182); $splash.Controls.Add($lSp2)
    $spT = New-Object System.Windows.Forms.Timer; $spT.Interval = 22
    $spT.Add_Tick({ $global:ps2Sp++; if ($splash.Opacity -lt 1.0) { $splash.Opacity = [Math]::Min(1.0, $splash.Opacity + 0.15) }; $splash.Invalidate(); if ($global:ps2Sp -ge 36) { $spT.Stop(); $splash.Close() } })
    $splash.Add_Shown({ $spT.Start() }); [void]$splash.ShowDialog(); $spT.Dispose(); $splash.Dispose()

    $form = New-Object System.Windows.Forms.Form
    $form.Icon = [System.Drawing.SystemIcons]::Application; $form.Text = "PS2 MATRIX // SYSTEM CONFIGURATION ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1160, 690); $form.StartPosition = "CenterScreen"; $form.FormBorderStyle = "None"; $form.BackColor = $cBg; $form.ForeColor = $cText

    # TOPO-ESQUERDA: IDENTIDADE + CHECKBOXES + CRONOMETRO (0..418, Y=0..176)
    $global:mouseOffset = $null
    $topLeft = New-Object System.Windows.Forms.Panel; $topLeft.Location = New-Object System.Drawing.Point(0, 0); $topLeft.Size = New-Object System.Drawing.Size(418, 176); $topLeft.BackColor = $cTop; $form.Controls.Add($topLeft)
    $topLeft.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $topLeft.Add_MouseMove({ if ($_.Button -eq "Left" -and $global:mouseOffset) { $p = [System.Windows.Forms.Control]::MousePosition; $p.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y); $form.Location = $p } })
    $topLeft.Add_Paint({
        $g = $_.Graphics
        for ($i = 0; $i -lt 6; $i++) {
            $br = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb((80 + ($i * 25)), 0, 210, 255))
            $g.FillRectangle($br, (14 + ($i * 11)), (12 + (24 - ($i * 4))), 7, (14 + ($i * 4))); $br.Dispose()
        }
        $pL = New-Object System.Drawing.Pen($cBorder, 1); $g.DrawLine($pL, 417, 0, 417, 176); $g.DrawLine($pL, 0, 175, 418, 175); $pL.Dispose()
    })

    $lblPsTitle = New-Object System.Windows.Forms.Label; $lblPsTitle.Text = "PS2 MATRIX BIOS"; $lblPsTitle.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold); $lblPsTitle.ForeColor = $cText; $lblPsTitle.AutoSize = $true; $lblPsTitle.Location = New-Object System.Drawing.Point(86, 12); $topLeft.Controls.Add($lblPsTitle)
    $lblPsSub = New-Object System.Windows.Forms.Label; $lblPsSub.Text = "$WinNome • ELSON ($VersaoAtual)"; $lblPsSub.Font = New-Object System.Drawing.Font("Consolas", 8, [System.Drawing.FontStyle]::Bold); $lblPsSub.ForeColor = $cCyan; $lblPsSub.AutoSize = $true; $lblPsSub.Location = New-Object System.Drawing.Point(87, 36); $topLeft.Controls.Add($lblPsSub)

    $lblRuntimePs2 = New-Object System.Windows.Forms.Label; $lblRuntimePs2.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimePs2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblRuntimePs2.ForeColor = $cIce; $lblRuntimePs2.AutoSize = $true; $lblRuntimePs2.Location = New-Object System.Drawing.Point(14, 62); $topLeft.Controls.Add($lblRuntimePs2)

    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(14, 90); $chkReiniciar.ForeColor = $cWarn; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $topLeft.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(110, 90); $chkDesligar.ForeColor = $cErr; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $topLeft.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair ao fim"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(202, 90); $chkSair.ForeColor = $cText; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $topLeft.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Relatório HTML"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(14, 118); $chkRelatorio.ForeColor = $cCyan; $topLeft.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo Teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(145, 118); $chkTeste.ForeColor = $cOk; $topLeft.Controls.Add($chkTeste)

    $lblPsNet = New-Object System.Windows.Forms.Label; $lblPsNet.Text = "Rede: verificando..."; $lblPsNet.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblPsNet.ForeColor = $cOk; $lblPsNet.AutoSize = $true; $lblPsNet.Location = New-Object System.Drawing.Point(14, 148); $topLeft.Controls.Add($lblPsNet)

    # TOPO-DIREITA: CONSOLE DE LOG NO TOPO + BARRA DE PROGRESSO (418..1160, Y=0..176)
    $topRight = New-Object System.Windows.Forms.Panel; $topRight.Location = New-Object System.Drawing.Point(418, 0); $topRight.Size = New-Object System.Drawing.Size(742, 176); $topRight.BackColor = $cTop; $form.Controls.Add($topRight)
    $topRight.Add_Paint({ $g = $_.Graphics; $pL = New-Object System.Drawing.Pen($cBorder, 1); $g.DrawLine($pL, 0, 175, 742, 175); $pL.Dispose() })

    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "BIOS PRONTA // SELECIONE UM BLOCO NAS TORRES ABAIXO"; $lblStatus.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = $cCyan; $lblStatus.Location = New-Object System.Drawing.Point(12, 8); $lblStatus.Size = New-Object System.Drawing.Size(630, 18); $topRight.Controls.Add($lblStatus)

    $btnMin = New-Object System.Windows.Forms.Button; $btnMin.Text = "—"; $btnMin.Size = New-Object System.Drawing.Size(38, 24); $btnMin.Location = New-Object System.Drawing.Point(660, 4); $btnMin.FlatStyle = "Flat"; $btnMin.FlatAppearance.BorderSize = 0; $btnMin.ForeColor = $cText; $btnMin.Add_Click({ $form.WindowState = "Minimized" }); $topRight.Controls.Add($btnMin)
    $btnClose = New-Object System.Windows.Forms.Button; $btnClose.Text = "✕"; $btnClose.Size = New-Object System.Drawing.Size(38, 24); $btnClose.Location = New-Object System.Drawing.Point(700, 4); $btnClose.FlatStyle = "Flat"; $btnClose.FlatAppearance.BorderSize = 0; $btnClose.ForeColor = $cText; $btnClose.Add_MouseEnter({ $this.BackColor = $cErr }); $btnClose.Add_MouseLeave({ $this.BackColor = $cTop }); $btnClose.Add_Click({ $form.Close() }); $topRight.Controls.Add($btnClose)

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(12, 30); $logContainer.Size = New-Object System.Drawing.Size(718, 124); $logContainer.BackColor = $cBg; $logContainer.BorderStyle = "FixedSingle"; $topRight.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(8, 5); $logBox.Size = New-Object System.Drawing.Size(686, 112); $logBox.BackColor = $cBg; $logBox.ForeColor = $cIce; $logBox.Font = New-Object System.Drawing.Font("Consolas", 8.8, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = "None"; $logContainer.Controls.Add($logBox)
    Initialize-LogErroClique

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(700, 0); $customScrollBg.Size = New-Object System.Drawing.Size(16, 124); $customScrollBg.BackColor = $cTower; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(2, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 118); $customScrollThumb.BackColor = $cCyan; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(12, 160); $progressBarBg.Size = New-Object System.Drawing.Size(718, 8); $progressBarBg.BackColor = $cBlock; $topRight.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = $cCyan; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-110, 0); $progressPulse.Size = New-Object System.Drawing.Size(110, 8); $progressPulse.BackColor = $cIce; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    # CORPO CENTRAL: 5 TORRES VERTICAIS LADO A LADO (SEM ABAS!)
    function New-Ps2Tower([int]$X, [int]$W, [string]$Header, [System.Drawing.Color]$Col) {
        $tw = New-Object System.Windows.Forms.Panel; $tw.Location = New-Object System.Drawing.Point($X, 184); $tw.Size = New-Object System.Drawing.Size($W, 456); $tw.BackColor = $cTower
        $tw.Add_Paint({
            $g = $_.Graphics; $p = New-Object System.Drawing.Pen($cBorder, 1.2); $g.DrawRectangle($p, 0, 0, ($this.Width - 1), ($this.Height - 1)); $p.Dispose()
            $br = New-Object System.Drawing.SolidBrush($Col); $g.FillRectangle($br, 0, 0, $this.Width, 3); $br.Dispose()
        })
        $lbl = New-Object System.Windows.Forms.Label; $lbl.Text = $Header; $lbl.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lbl.ForeColor = $Col; $lbl.Location = New-Object System.Drawing.Point(10, 8); $lbl.Size = New-Object System.Drawing.Size(($W - 20), 18); $tw.Controls.Add($lbl)
        $form.Controls.Add($tw)
        return $tw
    }

    function Add-TowerBlock($Tower, [int]$Y, [int]$H, [string]$Title, [string]$Sub, [System.Drawing.Color]$TagCol, [scriptblock]$Act) {
        $w = $Tower.Width - 16
        $b = New-Object System.Windows.Forms.Panel; $b.Location = New-Object System.Drawing.Point(8, $Y); $b.Size = New-Object System.Drawing.Size($w, $H); $b.BackColor = $cBlock; $b.Cursor = "Hand"; $b.Tag = @{ Act = $Act; Col = $TagCol }
        $b.Add_Paint({
            $g = $_.Graphics; $p = New-Object System.Drawing.Pen($this.Tag.Col, 1.2); $g.DrawRectangle($p, 0, 0, ($this.Width - 1), ($this.Height - 1)); $p.Dispose()
            $br = New-Object System.Drawing.SolidBrush($this.Tag.Col); $g.FillRectangle($br, 0, 0, 4, $this.Height); $br.Dispose()
        })
        $lt = New-Object System.Windows.Forms.Label; $lt.Text = $Title; $lt.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $lt.ForeColor = $cText; $lt.Location = New-Object System.Drawing.Point(10, 6); $lt.Size = New-Object System.Drawing.Size(($w - 14), 18); $lt.Cursor = "Hand"; $b.Controls.Add($lt)
        $ld = New-Object System.Windows.Forms.Label; $ld.Text = $Sub; $ld.Font = New-Object System.Drawing.Font("Segoe UI", 7.8); $ld.ForeColor = $cMuted; $ld.Location = New-Object System.Drawing.Point(10, 24); $ld.Size = New-Object System.Drawing.Size(($w - 14), ($H - 28)); $ld.Cursor = "Hand"; $b.Controls.Add($ld)
        $b.Add_MouseEnter({ $this.BackColor = $cHover }); $b.Add_MouseLeave({ if (-not $this.ClientRectangle.Contains($this.PointToClient([System.Windows.Forms.Cursor]::Position))) { $this.BackColor = $cBlock } })
        $b.Add_Click({ try { & $this.Tag.Act } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        foreach ($s in @($lt, $ld)) {
            $s.Add_MouseEnter({ $this.Parent.BackColor = $cHover })
            $s.Add_MouseLeave({ $p = $this.Parent; if (-not $p.ClientRectangle.Contains($p.PointToClient([System.Windows.Forms.Cursor]::Position))) { $p.BackColor = $cBlock } })
            $s.Add_Click({ try { & $this.Parent.Tag.Act } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        }
        $Tower.Controls.Add($b)
    }

    # TORRE 1: PACOTES & ATIVACAO
    $t1 = New-Ps2Tower 12 220 "TORRE 01 // PACOTES" $cCyan
    Add-TowerBlock $t1 32 76 "TUDO + OFFICE 365" "Chrome, Adobe, WinRAR, MSI e Office + Atalhos" $cCyan {
        Start-Task "TUDO com Office" (Lote @((Passo 1 5 "Chrome" (W "Google.Chrome")),(Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 5 5 "Office" "Install-OfficeDeployment"))) -total 5
    }
    Add-TowerBlock $t1 116 76 "TUDO (SEM MSI)" "Chrome, Adobe, WinRAR e Office 365 + Atalhos" $cOk {
        Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @((Passo 1 4 "Chrome" (W "Google.Chrome")),(Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 4 "Office" "Install-OfficeDeployment"))) -total 4
    }
    Add-TowerBlock $t1 200 72 "PACOTE ESSENCIAL (3x)" "Somente Chrome, Acrobat Reader e WinRAR" $cIce {
        Start-Task "TUDO Sem MSI e sem Office" (Lote @((Passo 1 3 "Chrome" (W "Google.Chrome")),(Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 3 "WinRAR" (W "RARLab.WinRAR")))) -total 3
    }
    Add-TowerBlock $t1 280 76 "KIT GAMER COMPLETO" "Plano Energia + MSI + .NET + VC++ + DirectX + GPU" $cCyan {
        Start-Task "Kit Gamer" (Lote @((Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),(Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),(Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),(Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),(Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),(Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),(Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'"))) -total 8
    }
    Add-TowerBlock $t1 364 40 "WINDOWS AT (HWID)" "Ativação digital permanente" $cWarn { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru }
    Add-TowerBlock $t1 410 38 "OFFICE AT (OHOOK)" "Ativação do pacote Office" $cErr { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru }

    # TORRE 2: PROGRAMAS INDIVIDUAIS
    $t2 = New-Ps2Tower 240 220 "TORRE 02 // PROGRAMAS" $cIce
    Add-TowerBlock $t2 32  54 "GOOGLE CHROME" "Navegador + Barra de Tarefas" $cCyan { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-TowerBlock $t2 92  54 "WINRAR + LICENÇA" "Compactador 64-bit registrado" $cWarn { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-TowerBlock $t2 152 54 "MSI AFTERBURNER" "Monitoramento e curva GPU" $cIce { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-TowerBlock $t2 212 54 "ADOBE ACROBAT" "Leitor oficial de PDF 64-bit" $cErr { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-TowerBlock $t2 272 54 "SUMATRA PDF (LEVE)" "Leitor rápido alternativo" $cOk { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-TowerBlock $t2 332 54 "MICROSOFT OFFICE" "Instalação Office 365 + Atalhos" $cCyan { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-TowerBlock $t2 392 54 "ATALHOS DO OFFICE" "Gera pasta no Desktop" $cOk { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    # TORRE 3: RUNTIMES GAMER
    $t3 = New-Ps2Tower 468 220 "TORRE 03 // KIT GAMER" $cOk
    Add-TowerBlock $t3 32  64 "DESEMPENHO MÁXIMO" "Ativa plano oculto de energia" $cCyan { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-TowerBlock $t3 102 64 "VISUAL C++ AIO" "Bibliotecas x64 e x86 (2015-2022)" $cOk { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-TowerBlock $t3 172 64 "DIRECTX RUNTIMES" "Bibliotecas gráficas DirectX" $cIce { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-TowerBlock $t3 242 64 ".NET RUNTIME 8" "Desktop Runtime moderno" $cCyan { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-TowerBlock $t3 312 64 ".NET FRAMEWORK 3.5" "Ativação via DISM / Update" $cWarn { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-TowerBlock $t3 382 64 "APP OFICIAL DA GPU" "NVIDIA, AMD ou Intel automático" $cOk { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    # TORRE 4: LOJAS DE JOGOS
    $t4 = New-Ps2Tower 696 220 "TORRE 04 // LOJAS" $cWarn
    $ps2Stores = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $ps2StoreChks = @(); $si = 0
    foreach ($sn in $ps2Stores.Keys) {
        $si++
        $cS = New-Object System.Windows.Forms.CheckBox; $cS.Text = " $sn"; $cS.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $cS.ForeColor = $cText; $cS.BackColor = $cBlock; $cS.Padding = New-Object System.Windows.Forms.Padding(8, 0, 0, 0)
        $cS.Location = New-Object System.Drawing.Point(8, (32 + (($si - 1) * 52))); $cS.Size = New-Object System.Drawing.Size(204, 44); $cS.Tag = $ps2Stores[$sn]; $cS.Cursor = "Hand"
        $ps2StoreChks += $cS; $t4.Controls.Add($cS)
    }
    $chkPs2AllSt = New-Object System.Windows.Forms.CheckBox; $chkPs2AllSt.Text = "Todas"; $chkPs2AllSt.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $chkPs2AllSt.ForeColor = $cCyan; $chkPs2AllSt.AutoSize = $true; $chkPs2AllSt.Location = New-Object System.Drawing.Point(10, 352); $chkPs2AllSt.Add_CheckedChanged({ foreach ($c in $ps2StoreChks) { $c.Checked = $this.Checked } }); $t4.Controls.Add($chkPs2AllSt)
    $btnPs2St = New-Object System.Windows.Forms.Button; $btnPs2St.Text = "INSTALAR LOJAS"; $btnPs2St.Location = New-Object System.Drawing.Point(8, 382); $btnPs2St.Size = New-Object System.Drawing.Size(204, 62); $btnPs2St.FlatStyle = "Flat"; $btnPs2St.FlatAppearance.BorderSize = 0; $btnPs2St.BackColor = $cCyan; $btnPs2St.ForeColor = $cBg; $btnPs2St.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $btnPs2St.Cursor = "Hand"
    $btnPs2St.Add_Click({
        $sel = @($ps2StoreChks | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $t4.Controls.Add($btnPs2St)

    # TORRE 5: SISTEMA & MATRIZ 21x
    $t5 = New-Ps2Tower 924 224 "TORRE 05 // SISTEMA" $cCyan
    Add-TowerBlock $t5 32  74 "WINDOWS UPDATE" "Atualizações acumulativas" $cCyan { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-TowerBlock $t5 114 74 "DRIVERS UPDATE" "Busca via Windows Update" $cIce { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-TowerBlock $t5 196 74 "BACKUP DRIVERS" "Exporta drivers antes de formatar" $cOk { Start-DriversBackup }
    Add-TowerBlock $t5 278 74 "RESTAURAR DRIVERS" "Reinstala drivers do backup" $cWarn { Start-DriversRestore }
    Add-TowerBlock $t5 360 86 "PERSONALIZADA (21x)" "Abre checklist completo com os 21 módulos" $cErr {
        $mP = New-Object System.Windows.Forms.Form; $mP.ClientSize = New-Object System.Drawing.Size(470, 540); $mP.StartPosition = "CenterParent"; $mP.FormBorderStyle = "None"; $mP.BackColor = $cBg; $mP.ForeColor = $cText
        $bC = New-Object System.Windows.Forms.Button; $bC.Text = "✕"; $bC.Size = New-Object System.Drawing.Size(42, 32); $bC.Location = New-Object System.Drawing.Point(428, 0); $bC.FlatStyle = "Flat"; $bC.FlatAppearance.BorderSize = 0; $bC.ForeColor = $cText; $bC.Add_Click({ $mP.Close() }); $mP.Controls.Add($bC)
        $lT = New-Object System.Windows.Forms.Label; $lT.Text = "MEMORY CARD // SELEÇÃO 21 MÓDULOS:"; $lT.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $lT.ForeColor = $cCyan; $lT.AutoSize = $true; $lT.Location = New-Object System.Drawing.Point(18, 14); $mP.Controls.Add($lT)
        $allItems = [ordered]@{ "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner"); "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"; "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"; ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"; "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"; "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy"); "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App"); "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate" }
        $cList = @(); $ix = 0; foreach ($in in $allItems.Keys) { $ix++; $cI = ($ix - 1) % 2; $rI = [Math]::Floor(($ix - 1) / 2); $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = $in; $ck.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.Size = New-Object System.Drawing.Size(205, 28); $ck.Location = New-Object System.Drawing.Point((22 + ($cI * 220)), (52 + ($rI * 36))); $ck.Tag = $allItems[$in]; $cList += $ck; $mP.Controls.Add($ck) }
        $ckAll = New-Object System.Windows.Forms.CheckBox; $ckAll.Text = "Marcar / Desmarcar Todos"; $ckAll.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ckAll.AutoSize = $true; $ckAll.Location = New-Object System.Drawing.Point(255, 444); $ckAll.ForeColor = $cIce; $ckAll.Add_CheckedChanged({ foreach ($c in $cList) { $c.Checked = $this.Checked } }); $mP.Controls.Add($ckAll)
        $bOk = New-Object System.Windows.Forms.Button; $bOk.Text = "GRAVAR E EXECUTAR"; $bOk.Size = New-Object System.Drawing.Size(420, 44); $bOk.Location = New-Object System.Drawing.Point(25, 478); $bOk.FlatStyle = "Flat"; $bOk.FlatAppearance.BorderSize = 0; $bOk.BackColor = $cCyan; $bOk.ForeColor = $cBg; $bOk.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold)
        $bOk.Add_Click({ $sel = @($cList | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }; $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }; $mP.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count })
        $mP.Controls.Add($bOk); [void]$mP.ShowDialog($form); $mP.Dispose()
    }

    # RODAPE PS2 BUTTON LEGEND
    $footer = New-Object System.Windows.Forms.Panel; $footer.Location = New-Object System.Drawing.Point(0, 648); $footer.Size = New-Object System.Drawing.Size(1160, 42); $footer.BackColor = $cTop; $form.Controls.Add($footer)
    $lblLegend = New-Object System.Windows.Forms.Label; $lblLegend.Text = "  ✕ SELECIONAR BLOCO     △ VER TABELA DE ERROS     □ LIMPAR CONSOLE     ○ ENCERRAR"; $lblLegend.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblLegend.ForeColor = $cIce; $lblLegend.AutoSize = $true; $lblLegend.Location = New-Object System.Drawing.Point(14, 13); $footer.Controls.Add($lblLegend)

    $bErr = New-Object System.Windows.Forms.Button; $bErr.Text = "△ ERROS"; $bErr.Size = New-Object System.Drawing.Size(110, 30); $bErr.Location = New-Object System.Drawing.Point(804, 6); $bErr.FlatStyle = "Flat"; $bErr.FlatAppearance.BorderSize = 1; $bErr.FlatAppearance.BorderColor = $cCyan; $bErr.BackColor = $cBlock; $bErr.ForeColor = $cCyan; $bErr.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $bErr.Add_Click({ Open-TabelaDeErros }); $footer.Controls.Add($bErr)
    $bClr = New-Object System.Windows.Forms.Button; $bClr.Text = "□ LIMPAR"; $bClr.Size = New-Object System.Drawing.Size(110, 30); $bClr.Location = New-Object System.Drawing.Point(922, 6); $bClr.FlatStyle = "Flat"; $bClr.FlatAppearance.BorderSize = 1; $bClr.FlatAppearance.BorderColor = $cBorder; $bClr.BackColor = $cBlock; $bClr.ForeColor = $cText; $bClr.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $bClr.Add_Click({ $logBox.Clear(); Update-CustomScroll }); $footer.Controls.Add($bClr)
    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "○ SAIR"; $sair.Size = New-Object System.Drawing.Size(108, 30); $sair.Location = New-Object System.Drawing.Point(1040, 6); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cErr; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $sair.Add_Click({ $form.Close() }); $footer.Controls.Add($sair)

    function Update-Ps2Net {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object { $_.OperationalStatus -eq 'Up' -and $_.NetworkInterfaceType -ne 'Loopback' -and $_.NetworkInterfaceType -ne 'Tunnel' -and $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth' }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq 'Ethernet' } | Select-Object -First 1
            if ($eth) { $mbps = [Math]::Round($eth.Speed / 1000000); $lblPsNet.Text = "● Cabo Ethernet ($mbps Mbps)"; $lblPsNet.ForeColor = $cOk }
            elseif ($nics) { $lblPsNet.Text = "▲ Wi-Fi Ativo"; $lblPsNet.ForeColor = $cWarn }
            else { $lblPsNet.Text = "✕ Sem Rede"; $lblPsNet.ForeColor = $cErr }
        } catch {}
    }
    Update-Ps2Net

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -110
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) { $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)); Update-CustomProgress $global:progressVal }
            $progressPulse.Visible = $true; $global:pulsePos += 24; if ($global:pulsePos -gt 718) { $global:pulsePos = -110 }; $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    }); $animTimer.Start()
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2500; $netTimer.Add_Tick({ Update-Ps2Net }); $netTimer.Start()
    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800; $timer.Add_Tick({ Invoke-TickTarefas }); $timer.Start()
    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    $UI = @{ ProgressWidth = 718; LogLineMin = 14; ThumbMin = 24; DlgBack = $cBg; DlgPanel = $cTower; DlgBtn = $cBlock; DlgHover = $cHover; DlgFore = $cText; DlgMuted = $cMuted; DlgAccent = $cCyan; BarStart = $cCyan; StatusBatch = $cCyan; StatusSingle = $cIce; StatusOk = $cOk; StatusErr = $cErr; BarOk = $cOk; BarErr = $cErr }
    $lblRuntime = $lblRuntimePs2; $global:appStartTime = Get-Date
    $form.Show(); Update-CustomScroll; Invoke-ChecagemInicial
    Reflow-Lojas $ps2StoreChks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form); Invoke-AoEncerrar
    $netTimer.Dispose(); $animTimer.Dispose(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'CARBON') {
    # =================================================================
    # MODO 6: CARBON RGB // ARQUITETURA COCKPIT 3 COLUNAS (LOG NO CENTRO!)
    # Layout exclusivo:
    # - Asa Esquerda (0..340): Lotes Rapidos, Ativacao e Sistema
    # - Coluna Central (350..830): Log e Barra de Progresso BEM NO MEIO DA TELA + Controles
    # - Asa Direita (840..1180): Programas Individuais, Kit Gamer e Lojas
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $cBg     = [System.Drawing.Color]::FromArgb(11, 12, 15)
    $cTop    = [System.Drawing.Color]::FromArgb(7, 8, 10)
    $cPanel  = [System.Drawing.Color]::FromArgb(17, 19, 24)
    $cCard   = [System.Drawing.Color]::FromArgb(24, 27, 34)
    $cHover  = [System.Drawing.Color]::FromArgb(42, 26, 36)
    $cBorder = [System.Drawing.Color]::FromArgb(62, 34, 44)
    $cRed    = [System.Drawing.Color]::FromArgb(255, 30, 66)
    $cOrange = [System.Drawing.Color]::FromArgb(255, 138, 0)
    $cOk     = [System.Drawing.Color]::FromArgb(16, 235, 130)
    $cCyan   = [System.Drawing.Color]::FromArgb(56, 189, 248)
    $cText   = [System.Drawing.Color]::FromArgb(245, 246, 250)
    $cMuted  = [System.Drawing.Color]::FromArgb(156, 163, 178)

    # Splash Carbon RPM Gauge
    $splash = New-Object System.Windows.Forms.Form; $splash.ClientSize = New-Object System.Drawing.Size(480, 230); $splash.StartPosition = "CenterScreen"; $splash.FormBorderStyle = "None"; $splash.BackColor = $cBg; $splash.Opacity = 0.0
    $global:cbSp = 0
    $splash.Add_Paint({
        $g = $_.Graphics; $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias; $st = $global:cbSp
        $rgb = New-Object System.Drawing.Drawing2D.LinearGradientBrush((New-Object System.Drawing.Rectangle(0, 0, 480, 4)), $cRed, $cOrange, 0.0); $g.FillRectangle($rgb, 0, 0, 480, 4); $rgb.Dispose()
        $pBg = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(40, 255, 255, 255), 7); $pFg = New-Object System.Drawing.Pen($cRed, 7)
        $g.DrawArc($pBg, 195, 22, 90, 90, 135, 270); $g.DrawArc($pFg, 195, 22, 90, 90, 135, [int]([Math]::Min(1.0, ($st / 34.0)) * 270))
        $pBg.Dispose(); $pFg.Dispose()
        $pF = New-Object System.Drawing.Pen($cRed, 1.5); $g.DrawRectangle($pF, 0, 0, 479, 229); $pF.Dispose()
    })
    $lC1 = New-Object System.Windows.Forms.Label; $lC1.Text = "CARBON RGB // TELEMETRY COCKPIT"; $lC1.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold); $lC1.ForeColor = $cText; $lC1.TextAlign = "MiddleCenter"; $lC1.Size = New-Object System.Drawing.Size(440, 28); $lC1.Location = New-Object System.Drawing.Point(20, 132); $splash.Controls.Add($lC1)
    $lC2 = New-Object System.Windows.Forms.Label; $lC2.Text = "LAYOUT COCKPIT 3 COLUNAS • ELSON ($VersaoAtual)"; $lC2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lC2.ForeColor = $cOrange; $lC2.TextAlign = "MiddleCenter"; $lC2.Size = New-Object System.Drawing.Size(440, 20); $lC2.Location = New-Object System.Drawing.Point(20, 166); $splash.Controls.Add($lC2)
    $spT = New-Object System.Windows.Forms.Timer; $spT.Interval = 22
    $spT.Add_Tick({ $global:cbSp++; if ($splash.Opacity -lt 1.0) { $splash.Opacity = [Math]::Min(1.0, $splash.Opacity + 0.15) }; $splash.Invalidate(); if ($global:cbSp -ge 34) { $spT.Stop(); $splash.Close() } })
    $splash.Add_Shown({ $spT.Start() }); [void]$splash.ShowDialog(); $spT.Dispose(); $splash.Dispose()

    $form = New-Object System.Windows.Forms.Form; $form.Icon = [System.Drawing.SystemIcons]::Application; $form.Text = "CARBON RGB // COCKPIT ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1180, 690); $form.StartPosition = "CenterScreen"; $form.FormBorderStyle = "None"; $form.BackColor = $cBg; $form.ForeColor = $cText

    # TOP RGB HEADER BAR
    $global:mouseOffset = $null
    $topBar = New-Object System.Windows.Forms.Panel; $topBar.Location = New-Object System.Drawing.Point(0, 0); $topBar.Size = New-Object System.Drawing.Size(1180, 40); $topBar.BackColor = $cTop; $form.Controls.Add($topBar)
    $topBar.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $topBar.Add_MouseMove({ if ($_.Button -eq "Left" -and $global:mouseOffset) { $p = [System.Windows.Forms.Control]::MousePosition; $p.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y); $form.Location = $p } })
    $topBar.Add_Paint({
        $g = $_.Graphics; $rgb = New-Object System.Drawing.Drawing2D.LinearGradientBrush((New-Object System.Drawing.Rectangle(0, 37, 1180, 3)), $cRed, $cOrange, 0.0); $g.FillRectangle($rgb, 0, 37, 1180, 3); $rgb.Dispose()
    })
    $lblCbHead = New-Object System.Windows.Forms.Label; $lblCbHead.Text = "⚡ CARBON EDITION // COCKPIT DE BANCADA • $WinNome ($VersaoAtual)"; $lblCbHead.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $lblCbHead.ForeColor = $cRed; $lblCbHead.AutoSize = $true; $lblCbHead.Location = New-Object System.Drawing.Point(14, 11); $topBar.Controls.Add($lblCbHead)
    $lblCbNet = New-Object System.Windows.Forms.Label; $lblCbNet.Text = "Rede..."; $lblCbNet.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblCbNet.ForeColor = $cOk; $lblCbNet.AutoSize = $true; $lblCbNet.Location = New-Object System.Drawing.Point(850, 12); $topBar.Controls.Add($lblCbNet)
    $bMin = New-Object System.Windows.Forms.Button; $bMin.Text = "—"; $bMin.Size = New-Object System.Drawing.Size(40, 37); $bMin.Location = New-Object System.Drawing.Point(1096, 0); $bMin.FlatStyle = "Flat"; $bMin.FlatAppearance.BorderSize = 0; $bMin.ForeColor = $cText; $bMin.Add_Click({ $form.WindowState = "Minimized" }); $topBar.Controls.Add($bMin)
    $bCls = New-Object System.Windows.Forms.Button; $bCls.Text = "✕"; $bCls.Size = New-Object System.Drawing.Size(44, 37); $bCls.Location = New-Object System.Drawing.Point(1136, 0); $bCls.FlatStyle = "Flat"; $bCls.FlatAppearance.BorderSize = 0; $bCls.ForeColor = $cText; $bCls.Add_MouseEnter({ $this.BackColor = $cRed }); $bCls.Add_MouseLeave({ $this.BackColor = $cTop }); $bCls.Add_Click({ $form.Close() }); $topBar.Controls.Add($bCls)

    function Add-WingBtn($Parent, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$Txt, [System.Drawing.Color]$Stripe, [scriptblock]$Act) {
        $b = New-Object System.Windows.Forms.Button; $b.Text = "  $Txt"; $b.Location = New-Object System.Drawing.Point($X, $Y); $b.Size = New-Object System.Drawing.Size($W, $H)
        $b.FlatStyle = "Flat"; $b.FlatAppearance.BorderSize = 1; $b.FlatAppearance.BorderColor = $cBorder; $b.BackColor = $cCard; $b.ForeColor = $cText; $b.TextAlign = "MiddleLeft"
        $b.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $b.Cursor = "Hand"; $b.Tag = @{ Act = $Act; Col = $Stripe }
        $b.Add_Paint({ $g = $_.Graphics; $br = New-Object System.Drawing.SolidBrush($this.Tag.Col); $g.FillRectangle($br, 0, 0, 4, $this.Height); $br.Dispose() })
        $b.Add_MouseEnter({ $this.BackColor = $cHover }); $b.Add_MouseLeave({ $this.BackColor = $cCard })
        $b.Add_Click({ try { & $this.Tag.Act } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        $Parent.Controls.Add($b)
    }

    # ASA ESQUERDA (X=10..342, Y=48..678): TURBO BATCH, ATIVACAO E SISTEMA
    $leftWing = New-Object System.Windows.Forms.Panel; $leftWing.Location = New-Object System.Drawing.Point(10, 48); $leftWing.Size = New-Object System.Drawing.Size(332, 630); $leftWing.BackColor = $cPanel; $form.Controls.Add($leftWing)
    $lW1 = New-Object System.Windows.Forms.Label; $lW1.Text = "// ASA ESQUERDA: LOTES & SISTEMA"; $lW1.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lW1.ForeColor = $cRed; $lW1.Location = New-Object System.Drawing.Point(10, 8); $lW1.AutoSize = $true; $leftWing.Controls.Add($lW1)

    Add-WingBtn $leftWing 10 32  312 46 "INSTALAR TUDO + OFFICE 365 (5x)" $cRed { Start-Task "TUDO com Office" (Lote @((Passo 1 5 "Chrome" (W "Google.Chrome")),(Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 5 5 "Office" "Install-OfficeDeployment"))) -total 5 }
    Add-WingBtn $leftWing 10 84  312 46 "INSTALAR TUDO SEM MSI (4x)" $cOk { Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @((Passo 1 4 "Chrome" (W "Google.Chrome")),(Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 4 "Office" "Install-OfficeDeployment"))) -total 4 }
    Add-WingBtn $leftWing 10 136 312 44 "PACOTE ESSENCIAL LEVE (3x)" $cCyan { Start-Task "TUDO Sem MSI e sem Office" (Lote @((Passo 1 3 "Chrome" (W "Google.Chrome")),(Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 3 "WinRAR" (W "RARLab.WinRAR")))) -total 3 }
    Add-WingBtn $leftWing 10 186 312 46 "KIT GAMER COMPLETO (8x)" $cOrange { Start-Task "Kit Gamer" (Lote @((Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),(Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),(Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),(Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),(Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),(Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),(Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'"))) -total 8 }
    Add-WingBtn $leftWing 10 242 152 42 "WINDOWS AT" $cOrange { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru }
    Add-WingBtn $leftWing 170 242 152 42 "OFFICE AT" $cRed { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru }

    $lW1b = New-Object System.Windows.Forms.Label; $lW1b.Text = "// MANUTENÇÃO & DRIVERS"; $lW1b.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lW1b.ForeColor = $cOrange; $lW1b.Location = New-Object System.Drawing.Point(10, 298); $lW1b.AutoSize = $true; $leftWing.Controls.Add($lW1b)
    Add-WingBtn $leftWing 10 320 312 44 "WINDOWS UPDATE" $cCyan { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-WingBtn $leftWing 10 370 312 44 "DRIVERS UPDATE" $cCyan { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-WingBtn $leftWing 10 420 312 44 "BACKUP DE DRIVERS" $cOk { Start-DriversBackup }
    Add-WingBtn $leftWing 10 470 312 44 "RESTAURAR DRIVERS" $cOrange { Start-DriversRestore }
    Add-WingBtn $leftWing 10 524 312 94 "ABRIR MATRIZ PERSONALIZADA (21x)" $cRed {
        $mC = New-Object System.Windows.Forms.Form; $mC.ClientSize = New-Object System.Drawing.Size(470, 540); $mC.StartPosition = "CenterParent"; $mC.FormBorderStyle = "None"; $mC.BackColor = $cBg; $mC.ForeColor = $cText
        $bC = New-Object System.Windows.Forms.Button; $bC.Text = "✕"; $bC.Size = New-Object System.Drawing.Size(42, 32); $bC.Location = New-Object System.Drawing.Point(428, 0); $bC.FlatStyle = "Flat"; $bC.FlatAppearance.BorderSize = 0; $bC.ForeColor = $cText; $bC.Add_Click({ $mC.Close() }); $mC.Controls.Add($bC)
        $lT = New-Object System.Windows.Forms.Label; $lT.Text = "CARBON // SELEÇÃO 21 MÓDULOS:"; $lT.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $lT.ForeColor = $cRed; $lT.AutoSize = $true; $lT.Location = New-Object System.Drawing.Point(18, 14); $mC.Controls.Add($lT)
        $allItems = [ordered]@{ "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner"); "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"; "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"; ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"; "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"; "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy"); "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App"); "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate" }
        $cList = @(); $ix = 0; foreach ($in in $allItems.Keys) { $ix++; $cI = ($ix - 1) % 2; $rI = [Math]::Floor(($ix - 1) / 2); $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = $in; $ck.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.Size = New-Object System.Drawing.Size(205, 28); $ck.Location = New-Object System.Drawing.Point((22 + ($cI * 220)), (52 + ($rI * 36))); $ck.Tag = $allItems[$in]; $cList += $ck; $mC.Controls.Add($ck) }
        $ckAll = New-Object System.Windows.Forms.CheckBox; $ckAll.Text = "Marcar / Desmarcar Todos"; $ckAll.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ckAll.AutoSize = $true; $ckAll.Location = New-Object System.Drawing.Point(255, 444); $ckAll.ForeColor = $cOrange; $ckAll.Add_CheckedChanged({ foreach ($c in $cList) { $c.Checked = $this.Checked } }); $mC.Controls.Add($ckAll)
        $bOk = New-Object System.Windows.Forms.Button; $bOk.Text = "DISPARAR SELECIONADOS"; $bOk.Size = New-Object System.Drawing.Size(420, 44); $bOk.Location = New-Object System.Drawing.Point(25, 478); $bOk.FlatStyle = "Flat"; $bOk.FlatAppearance.BorderSize = 0; $bOk.BackColor = $cRed; $bOk.ForeColor = [System.Drawing.Color]::White; $bOk.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold)
        $bOk.Add_Click({ $sel = @($cList | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }; $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }; $mC.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count })
        $mC.Controls.Add($bOk); [void]$mC.ShowDialog($form); $mC.Dispose()
    }

    # COLUNA CENTRAL (X=350..830, Y=48..678): LOG CENTRAL + PROGRESSO + CONTROLES
    $centerDeck = New-Object System.Windows.Forms.Panel; $centerDeck.Location = New-Object System.Drawing.Point(350, 48); $centerDeck.Size = New-Object System.Drawing.Size(480, 630); $centerDeck.BackColor = $cPanel; $form.Controls.Add($centerDeck)
    $centerDeck.Add_Paint({ $g = $_.Graphics; $p = New-Object System.Drawing.Pen($cRed, 1.5); $g.DrawRectangle($p, 0, 0, 479, 629); $p.Dispose() })

    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "TELEMETRIA CENTRAL PRONTA..."; $lblStatus.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = $cOrange; $lblStatus.Location = New-Object System.Drawing.Point(12, 10); $lblStatus.Size = New-Object System.Drawing.Size(456, 20); $centerDeck.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(12, 34); $progressBarBg.Size = New-Object System.Drawing.Size(456, 10); $progressBarBg.BackColor = $cCard; $centerDeck.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 10); $progressBarFill.BackColor = $cRed; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-90, 0); $progressPulse.Size = New-Object System.Drawing.Size(90, 10); $progressPulse.BackColor = $cOrange; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(12, 52); $logContainer.Size = New-Object System.Drawing.Size(456, 464); $logContainer.BackColor = $cTop; $logContainer.BorderStyle = "FixedSingle"; $centerDeck.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(8, 8); $logBox.Size = New-Object System.Drawing.Size(424, 446); $logBox.BackColor = $cTop; $logBox.ForeColor = $cText; $logBox.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = "None"; $logContainer.Controls.Add($logBox)
    Initialize-LogErroClique

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(438, 0); $customScrollBg.Size = New-Object System.Drawing.Size(16, 464); $customScrollBg.BackColor = $cCard; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(2, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 458); $customScrollThumb.BackColor = $cRed; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(14, 526); $chkReiniciar.ForeColor = $cOrange; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $centerDeck.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(104, 526); $chkDesligar.ForeColor = $cRed; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $centerDeck.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(190, 526); $chkSair.ForeColor = $cText; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $centerDeck.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Relatório"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(254, 526); $chkRelatorio.ForeColor = $cCyan; $centerDeck.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(344, 526); $chkTeste.ForeColor = $cOk; $centerDeck.Controls.Add($chkTeste)

    $lblRuntimeCb = New-Object System.Windows.Forms.Label; $lblRuntimeCb.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeCb.Font = New-Object System.Drawing.Font("Consolas", 8.8, [System.Drawing.FontStyle]::Bold); $lblRuntimeCb.ForeColor = $cOrange; $lblRuntimeCb.AutoSize = $true; $lblRuntimeCb.Location = New-Object System.Drawing.Point(14, 554); $centerDeck.Controls.Add($lblRuntimeCb)

    $bCbErr = New-Object System.Windows.Forms.Button; $bCbErr.Text = "TABELA ERROS"; $bCbErr.Size = New-Object System.Drawing.Size(140, 36); $bCbErr.Location = New-Object System.Drawing.Point(14, 582); $bCbErr.FlatStyle = "Flat"; $bCbErr.FlatAppearance.BorderSize = 1; $bCbErr.FlatAppearance.BorderColor = $cOrange; $bCbErr.BackColor = $cCard; $bCbErr.ForeColor = $cOrange; $bCbErr.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $bCbErr.Add_Click({ Open-TabelaDeErros }); $centerDeck.Controls.Add($bCbErr)
    $bCbClr = New-Object System.Windows.Forms.Button; $bCbClr.Text = "LIMPAR LOG"; $bCbClr.Size = New-Object System.Drawing.Size(140, 36); $bCbClr.Location = New-Object System.Drawing.Point(164, 582); $bCbClr.FlatStyle = "Flat"; $bCbClr.FlatAppearance.BorderSize = 1; $bCbClr.FlatAppearance.BorderColor = $cBorder; $bCbClr.BackColor = $cCard; $bCbClr.ForeColor = $cText; $bCbClr.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $bCbClr.Add_Click({ $logBox.Clear(); Update-CustomScroll }); $centerDeck.Controls.Add($bCbClr)
    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "SAIR"; $sair.Size = New-Object System.Drawing.Size(152, 36); $sair.Location = New-Object System.Drawing.Point(314, 582); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cRed; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $sair.Add_Click({ $form.Close() }); $centerDeck.Controls.Add($sair)

    # ASA DIREITA (X=838..1170, Y=48..678): APPS, RUNTIMES GAMER & LOJAS
    $rightWing = New-Object System.Windows.Forms.Panel; $rightWing.Location = New-Object System.Drawing.Point(838, 48); $rightWing.Size = New-Object System.Drawing.Size(332, 630); $rightWing.BackColor = $cPanel; $form.Controls.Add($rightWing)
    $lW2 = New-Object System.Windows.Forms.Label; $lW2.Text = "// ASA DIREITA: APPS, GAMER & LOJAS"; $lW2.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lW2.ForeColor = $cOrange; $lW2.Location = New-Object System.Drawing.Point(10, 8); $lW2.AutoSize = $true; $rightWing.Controls.Add($lW2)

    Add-WingBtn $rightWing 10 32  152 38 "Google Chrome" $cRed { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-WingBtn $rightWing 170 32 152 38 "WinRAR + Reg." $cOrange { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-WingBtn $rightWing 10 76  152 38 "MSI Afterburner" $cRed { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-WingBtn $rightWing 170 76 152 38 "Adobe Reader" $cCyan { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-WingBtn $rightWing 10 120 152 38 "Sumatra PDF" $cOk { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-WingBtn $rightWing 170 120 152 38 "Office 365" $cRed { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-WingBtn $rightWing 10 164 312 36 "Criar Atalhos do Office no Desktop" $cOk { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    $lW2b = New-Object System.Windows.Forms.Label; $lW2b.Text = "// RUNTIMES GAMER"; $lW2b.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lW2b.ForeColor = $cRed; $lW2b.Location = New-Object System.Drawing.Point(10, 210); $lW2b.AutoSize = $true; $rightWing.Controls.Add($lW2b)
    Add-WingBtn $rightWing 10 230 152 38 "Energia Máxima" $cOrange { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-WingBtn $rightWing 170 230 152 38 "Visual C++ AIO" $cRed { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-WingBtn $rightWing 10 274 152 38 "DirectX Runtimes" $cOk { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-WingBtn $rightWing 170 274 152 38 ".NET Runtime 8" $cCyan { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-WingBtn $rightWing 10 318 152 38 ".NET Framework 3.5" $cOrange { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-WingBtn $rightWing 170 318 152 38 "App Oficial GPU" $cRed { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    $lW2c = New-Object System.Windows.Forms.Label; $lW2c.Text = "// LOJAS DE JOGOS"; $lW2c.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lW2c.ForeColor = $cOrange; $lW2c.Location = New-Object System.Drawing.Point(10, 368); $lW2c.AutoSize = $true; $rightWing.Controls.Add($lW2c)
    $cbStores = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $cbStoreChks = @(); $si = 0
    foreach ($sn in $cbStores.Keys) {
        $si++; $col = ($si - 1) % 2; $row = [Math]::Floor(($si - 1) / 2)
        $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = " $sn"; $ck.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.BackColor = $cCard; $ck.Padding = New-Object System.Windows.Forms.Padding(8, 0, 0, 0)
        $ck.Location = New-Object System.Drawing.Point((10 + ($col * 160)), (390 + ($row * 44))); $ck.Size = New-Object System.Drawing.Size(152, 38); $ck.Tag = $cbStores[$sn]; $ck.Cursor = "Hand"
        $cbStoreChks += $ck; $rightWing.Controls.Add($ck)
    }
    $chkCbAllSt = New-Object System.Windows.Forms.CheckBox; $chkCbAllSt.Text = "Marcar Todas"; $chkCbAllSt.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkCbAllSt.ForeColor = $cOrange; $chkCbAllSt.AutoSize = $true; $chkCbAllSt.Location = New-Object System.Drawing.Point(12, 530); $chkCbAllSt.Add_CheckedChanged({ foreach ($c in $cbStoreChks) { $c.Checked = $this.Checked } }); $rightWing.Controls.Add($chkCbAllSt)
    $btnCbSt = New-Object System.Windows.Forms.Button; $btnCbSt.Text = "INSTALAR LOJAS SELECIONADAS"; $btnCbSt.Location = New-Object System.Drawing.Point(10, 560); $btnCbSt.Size = New-Object System.Drawing.Size(312, 58); $btnCbSt.FlatStyle = "Flat"; $btnCbSt.FlatAppearance.BorderSize = 0; $btnCbSt.BackColor = $cRed; $btnCbSt.ForeColor = [System.Drawing.Color]::White; $btnCbSt.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $btnCbSt.Cursor = "Hand"
    $btnCbSt.Add_Click({
        $sel = @($cbStoreChks | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $rightWing.Controls.Add($btnCbSt)

    function Update-CbNet {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object { $_.OperationalStatus -eq 'Up' -and $_.NetworkInterfaceType -ne 'Loopback' -and $_.NetworkInterfaceType -ne 'Tunnel' -and $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth' }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq 'Ethernet' } | Select-Object -First 1
            if ($eth) { $mbps = [Math]::Round($eth.Speed / 1000000); $lblCbNet.Text = "● Ethernet ($mbps Mbps)"; $lblCbNet.ForeColor = $cOk }
            elseif ($nics) { $lblCbNet.Text = "▲ Wi-Fi Ativo"; $lblCbNet.ForeColor = $cOrange }
            else { $lblCbNet.Text = "✕ Sem Rede"; $lblCbNet.ForeColor = $cRed }
        } catch {}
    }
    Update-CbNet

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -90
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) { $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)); Update-CustomProgress $global:progressVal }
            $progressPulse.Visible = $true; $global:pulsePos += 18; if ($global:pulsePos -gt 456) { $global:pulsePos = -90 }; $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    }); $animTimer.Start()
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2500; $netTimer.Add_Tick({ Update-CbNet }); $netTimer.Start()
    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800; $timer.Add_Tick({ Invoke-TickTarefas }); $timer.Start()
    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    $UI = @{ ProgressWidth = 456; LogLineMin = 14; ThumbMin = 26; DlgBack = $cBg; DlgPanel = $cPanel; DlgBtn = $cCard; DlgHover = $cHover; DlgFore = $cText; DlgMuted = $cMuted; DlgAccent = $cRed; BarStart = $cRed; StatusBatch = $cOrange; StatusSingle = $cCyan; StatusOk = $cOk; StatusErr = $cRed; BarOk = $cOk; BarErr = $cRed }
    $lblRuntime = $lblRuntimeCb; $global:appStartTime = Get-Date
    $form.Show(); Update-CustomScroll; Invoke-ChecagemInicial
    Reflow-Lojas $cbStoreChks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form); Invoke-AoEncerrar
    $netTimer.Dispose(); $animTimer.Dispose(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'MICA') {
    # =================================================================
    # MODO 7: OBSIDIAN MICA // WINDOWS 11 SETTINGS MASTER-DETAIL
    # Layout exclusivo:
    # - Rail Lateral Esquerdo (0..210): Menu vertical estilo Windows 11
    # - Centro (222..768): Lista de linhas estilo Settings (botao a direita)
    # - Inspetor Direito (780..1150): Status, Progresso, Opcoes e Log a DIREITA!
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $cBg     = [System.Drawing.Color]::FromArgb(16, 18, 24)
    $cRail   = [System.Drawing.Color]::FromArgb(12, 14, 19)
    $cCard   = [System.Drawing.Color]::FromArgb(24, 27, 36)
    $cRow    = [System.Drawing.Color]::FromArgb(30, 34, 45)
    $cHover  = [System.Drawing.Color]::FromArgb(40, 46, 60)
    $cBorder = [System.Drawing.Color]::FromArgb(52, 59, 76)
    $cSky    = [System.Drawing.Color]::FromArgb(56, 189, 248)
    $cMint   = [System.Drawing.Color]::FromArgb(52, 211, 153)
    $cWarn   = [System.Drawing.Color]::FromArgb(251, 191, 36)
    $cErr    = [System.Drawing.Color]::FromArgb(248, 113, 113)
    $cText   = [System.Drawing.Color]::FromArgb(241, 245, 249)
    $cMuted  = [System.Drawing.Color]::FromArgb(148, 163, 184)

    # Splash Fluent Windows 11
    $splash = New-Object System.Windows.Forms.Form; $splash.ClientSize = New-Object System.Drawing.Size(460, 220); $splash.StartPosition = "CenterScreen"; $splash.FormBorderStyle = "None"; $splash.BackColor = $cBg; $splash.Opacity = 0.0
    $global:mcSp = 0
    $splash.Add_Paint({
        $g = $_.Graphics; $b1 = New-Object System.Drawing.SolidBrush($cSky); $b2 = New-Object System.Drawing.SolidBrush($cMint)
        $g.FillRectangle($b1, 208, 34, 20, 20); $g.FillRectangle($b2, 232, 34, 20, 20); $g.FillRectangle($b2, 208, 58, 20, 20); $g.FillRectangle($b1, 232, 58, 20, 20)
        $b1.Dispose(); $b2.Dispose()
        $pF = New-Object System.Drawing.Pen($cBorder, 1.5); $g.DrawRectangle($pF, 0, 0, 459, 219); $pF.Dispose()
    })
    $lM1 = New-Object System.Windows.Forms.Label; $lM1.Text = "Obsidian Mica // Fluent Settings"; $lM1.Font = New-Object System.Drawing.Font("Segoe UI", 13, [System.Drawing.FontStyle]::Bold); $lM1.ForeColor = $cText; $lM1.TextAlign = "MiddleCenter"; $lM1.Size = New-Object System.Drawing.Size(420, 28); $lM1.Location = New-Object System.Drawing.Point(20, 102); $splash.Controls.Add($lM1)
    $lM2 = New-Object System.Windows.Forms.Label; $lM2.Text = "Arquitetura Master-Detail 3 Colunas • Elson ($VersaoAtual)"; $lM2.Font = New-Object System.Drawing.Font("Segoe UI", 9); $lM2.ForeColor = $cSky; $lM2.TextAlign = "MiddleCenter"; $lM2.Size = New-Object System.Drawing.Size(420, 22); $lM2.Location = New-Object System.Drawing.Point(20, 134); $splash.Controls.Add($lM2)
    $spT = New-Object System.Windows.Forms.Timer; $spT.Interval = 22
    $spT.Add_Tick({ $global:mcSp++; if ($splash.Opacity -lt 1.0) { $splash.Opacity = [Math]::Min(1.0, $splash.Opacity + 0.15) }; if ($global:mcSp -ge 32) { $spT.Stop(); $splash.Close() } })
    $splash.Add_Shown({ $spT.Start() }); [void]$splash.ShowDialog(); $spT.Dispose(); $splash.Dispose()

    $form = New-Object System.Windows.Forms.Form; $form.Icon = [System.Drawing.SystemIcons]::Application; $form.Text = "Obsidian Mica // Fluent Workspace ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1160, 680); $form.StartPosition = "CenterScreen"; $form.FormBorderStyle = "None"; $form.BackColor = $cBg; $form.ForeColor = $cText

    # COLUNA 1: RAIL LATERAL ESQUERDO (0..210)
    $global:mouseOffset = $null
    $rail = New-Object System.Windows.Forms.Panel; $rail.Location = New-Object System.Drawing.Point(0, 0); $rail.Size = New-Object System.Drawing.Size(210, 680); $rail.BackColor = $cRail; $form.Controls.Add($rail)
    $rail.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $rail.Add_MouseMove({ if ($_.Button -eq "Left" -and $global:mouseOffset) { $p = [System.Windows.Forms.Control]::MousePosition; $p.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y); $form.Location = $p } })
    $rail.Add_Paint({ $g = $_.Graphics; $p = New-Object System.Drawing.Pen($cBorder, 1); $g.DrawLine($p, 209, 0, 209, 680); $p.Dispose() })

    $lblMicaBrand = New-Object System.Windows.Forms.Label; $lblMicaBrand.Text = "Obsidian Mica"; $lblMicaBrand.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold); $lblMicaBrand.ForeColor = $cText; $lblMicaBrand.AutoSize = $true; $lblMicaBrand.Location = New-Object System.Drawing.Point(18, 18); $rail.Controls.Add($lblMicaBrand)
    $lblMicaVer = New-Object System.Windows.Forms.Label; $lblMicaVer.Text = "Elson • $VersaoAtual"; $lblMicaVer.Font = New-Object System.Drawing.Font("Segoe UI", 8.5); $lblMicaVer.ForeColor = $cSky; $lblMicaVer.AutoSize = $true; $lblMicaVer.Location = New-Object System.Drawing.Point(19, 42); $rail.Controls.Add($lblMicaVer)

    $micaPages = @{}; $micaNavs = @{}
    function Show-MicaPage([string]$Key) {
        foreach ($k in $micaPages.Keys) {
            $act = ($k -eq $Key); $micaPages[$k].Visible = $act
            if ($act) { $micaNavs[$k].BackColor = $cRow; $micaNavs[$k].ForeColor = $cSky } else { $micaNavs[$k].BackColor = $cRail; $micaNavs[$k].ForeColor = $cText }
        }
    }

    $navDefs = @(
        @{ Key = "Inicio";  Txt = "  🏠   Início e Lotes";     Y = 82 },
        @{ Key = "Apps";    Txt = "  📦   Aplicativos";        Y = 130 },
        @{ Key = "Gamer";   Txt = "  🎮   Kit Gamer";          Y = 178 },
        @{ Key = "Lojas";   Txt = "  🛒   Lojas de Jogos";     Y = 226 },
        @{ Key = "Sistema"; Txt = "  ⚙    Sistema e Drivers";  Y = 274 }
    )
    foreach ($nd in $navDefs) {
        $nb = New-Object System.Windows.Forms.Button; $nb.Text = $nd.Txt; $nb.Location = New-Object System.Drawing.Point(12, $nd.Y); $nb.Size = New-Object System.Drawing.Size(186, 40)
        $nb.FlatStyle = "Flat"; $nb.FlatAppearance.BorderSize = 0; $nb.TextAlign = "MiddleLeft"; $nb.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $nb.Cursor = "Hand"; $nb.Tag = $nd.Key
        $nb.Add_Click({ Show-MicaPage $this.Tag }); $rail.Controls.Add($nb); $micaNavs[$nd.Key] = $nb

        $pg = New-Object System.Windows.Forms.Panel; $pg.Location = New-Object System.Drawing.Point(222, 16); $pg.Size = New-Object System.Drawing.Size(546, 648); $pg.BackColor = $cBg; $pg.Visible = $false; $form.Controls.Add($pg); $micaPages[$nd.Key] = $pg
    }

    $lblMicaOs = New-Object System.Windows.Forms.Label; $lblMicaOs.Text = "$WinNome`r`nBuild $WinBuild"; $lblMicaOs.Font = New-Object System.Drawing.Font("Segoe UI", 8.5); $lblMicaOs.ForeColor = $cMuted; $lblMicaOs.Location = New-Object System.Drawing.Point(18, 534); $lblMicaOs.Size = New-Object System.Drawing.Size(176, 36); $rail.Controls.Add($lblMicaOs)
    $lblMicaNet = New-Object System.Windows.Forms.Label; $lblMicaNet.Text = "Verificando rede..."; $lblMicaNet.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $lblMicaNet.ForeColor = $cMint; $lblMicaNet.Location = New-Object System.Drawing.Point(18, 576); $lblMicaNet.Size = New-Object System.Drawing.Size(176, 22); $rail.Controls.Add($lblMicaNet)
    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "Encerrar Assistente"; $sair.Location = New-Object System.Drawing.Point(14, 616); $sair.Size = New-Object System.Drawing.Size(182, 42); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cErr; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $sair.Cursor = "Hand"; $sair.Add_Click({ $form.Close() }); $rail.Controls.Add($sair)

    # COLUNA 2: SETTINGS ROWS (LINHAS HORIZONTAIS ESTILO WINDOWS 11)
    function Add-SettingsRow($Page, [int]$Y, [int]$H, [string]$Title, [string]$Sub, [string]$BtnTxt, [System.Drawing.Color]$BtnCol, [scriptblock]$Act) {
        $row = New-Object System.Windows.Forms.Panel; $row.Location = New-Object System.Drawing.Point(0, $Y); $row.Size = New-Object System.Drawing.Size(546, $H); $row.BackColor = $cRow
        $row.Add_Paint({ $g = $_.Graphics; $p = New-Object System.Drawing.Pen($cBorder, 1); $g.DrawRectangle($p, 0, 0, ($this.Width - 1), ($this.Height - 1)); $p.Dispose() })
        $lt = New-Object System.Windows.Forms.Label; $lt.Text = $Title; $lt.Font = New-Object System.Drawing.Font("Segoe UI", 9.8, [System.Drawing.FontStyle]::Bold); $lt.ForeColor = $cText; $lt.Location = New-Object System.Drawing.Point(16, 10); $lt.Size = New-Object System.Drawing.Size(375, 22); $row.Controls.Add($lt)
        $ld = New-Object System.Windows.Forms.Label; $ld.Text = $Sub; $ld.Font = New-Object System.Drawing.Font("Segoe UI", 8.5); $ld.ForeColor = $cMuted; $ld.Location = New-Object System.Drawing.Point(16, 33); $ld.Size = New-Object System.Drawing.Size(375, ($H - 38)); $row.Controls.Add($ld)
        $btn = New-Object System.Windows.Forms.Button; $btn.Text = $BtnTxt; $btn.Location = New-Object System.Drawing.Point(404, [int](($H - 36) / 2)); $btn.Size = New-Object System.Drawing.Size(126, 36); $btn.FlatStyle = "Flat"; $btn.FlatAppearance.BorderSize = 0; $btn.BackColor = $BtnCol; $btn.ForeColor = $cRail; $btn.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $btn.Cursor = "Hand"; $btn.Tag = $Act
        $btn.Add_Click({ try { & $this.Tag } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        $row.Controls.Add($btn); $Page.Controls.Add($row)
    }

    # Pagina 1: Inicio
    $p1 = $micaPages["Inicio"]
    $h1 = New-Object System.Windows.Forms.Label; $h1.Text = "Pacotes Automatizados e Ativação"; $h1.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold); $h1.ForeColor = $cText; $h1.AutoSize = $true; $h1.Location = New-Object System.Drawing.Point(0, 0); $p1.Controls.Add($h1)
    Add-SettingsRow $p1 42  84 "Instalar Tudo + Office 365 (5 módulos)" "Google Chrome, Acrobat Reader, WinRAR, MSI Afterburner e Office 365 com atalhos." "Instalar Tudo" $cSky { Start-Task "TUDO com Office" (Lote @((Passo 1 5 "Chrome" (W "Google.Chrome")),(Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 5 5 "Office" "Install-OfficeDeployment"))) -total 5 }
    Add-SettingsRow $p1 136 84 "Instalar Tudo Sem MSI Afterburner (4 módulos)" "Ideal para notebooks e estações corporativas: Chrome, Acrobat Reader, WinRAR e Office." "Instalar Lote" $cMint { Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @((Passo 1 4 "Chrome" (W "Google.Chrome")),(Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 4 "Office" "Install-OfficeDeployment"))) -total 4 }
    Add-SettingsRow $p1 230 84 "Pacote Essencial Leve (3 módulos)" "Instalação rápida de Chrome, Adobe Acrobat Reader e WinRAR registrado." "Instalar 3x" $cSky { Start-Task "TUDO Sem MSI e sem Office" (Lote @((Passo 1 3 "Chrome" (W "Google.Chrome")),(Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 3 "WinRAR" (W "RARLab.WinRAR")))) -total 3 }
    Add-SettingsRow $p1 324 84 "Kit Gamer Completo (8 módulos)" "Desempenho Máximo, Afterburner, .NET 8 e 10, Visual C++ AIO, DirectX, App GPU e .NET 3.5." "Instalar Kit" $cMint { Start-Task "Kit Gamer" (Lote @((Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),(Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),(Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),(Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),(Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),(Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),(Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'"))) -total 8 }
    Add-SettingsRow $p1 418 72 "Ativação Digital do Windows (Windows AT)" "Executa ativação permanente via script oficial." "Ativar Win" $cWarn { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru }
    Add-SettingsRow $p1 500 72 "Ativação do Microsoft Office (Office AT)" "Aplica método Ohook para licenciamento do Office." "Ativar Office" $cWarn { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru }

    # Pagina 2: Aplicativos
    $p2 = $micaPages["Apps"]
    $h2 = New-Object System.Windows.Forms.Label; $h2.Text = "Aplicativos Individuais"; $h2.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold); $h2.ForeColor = $cText; $h2.AutoSize = $true; $h2.Location = New-Object System.Drawing.Point(0, 0); $p2.Controls.Add($h2)
    Add-SettingsRow $p2 42  76 "Google Chrome" "Navegador web + fixação automática na barra de tarefas." "Instalar" $cSky { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-SettingsRow $p2 126 76 "WinRAR 64-bit + Licença" "Compactador de arquivos com registro automático." "Instalar" $cMint { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-SettingsRow $p2 210 76 "MSI Afterburner" "Monitoramento de hardware e controle de GPU." "Instalar" $cSky { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-SettingsRow $p2 294 76 "Adobe Acrobat Reader 64-bit" "Leitor padrão de documentos PDF." "Instalar" $cSky { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-SettingsRow $p2 378 76 "Sumatra PDF (Leve)" "Alternativa ultrarrápida ao Adobe Reader." "Instalar" $cMint { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-SettingsRow $p2 462 76 "Microsoft Office 365" "Implantação automatizada do pacote Office + atalhos." "Instalar" $cSky { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-SettingsRow $p2 546 76 "Criar Atalhos do Office" "Gera pasta organizada de atalhos na Área de Trabalho." "Criar" $cMint { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    # Pagina 3: Kit Gamer
    $p3 = $micaPages["Gamer"]
    $h3 = New-Object System.Windows.Forms.Label; $h3.Text = "Otimização e Bibliotecas Gamer"; $h3.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold); $h3.ForeColor = $cText; $h3.AutoSize = $true; $h3.Location = New-Object System.Drawing.Point(0, 0); $p3.Controls.Add($h3)
    Add-SettingsRow $p3 42  88 "Plano de Energia: Desempenho Máximo" "Desbloqueia e ativa o perfil oculto de energia extrema." "Ativar" $cMint { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-SettingsRow $p3 140 88 "Visual C++ Redistributable AIO" "Bibliotecas x64 e x86 (2015-2022) para jogos." "Instalar" $cSky { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-SettingsRow $p3 238 88 "DirectX Runtimes Completos" "Bibliotecas gráficas DirectX End-User." "Instalar" $cMint { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-SettingsRow $p3 336 88 ".NET Desktop Runtime 8" "Runtime moderno para aplicativos desktop." "Instalar" $cSky { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-SettingsRow $p3 434 88 ".NET Framework 3.5 (SP1)" "Habilitação via DISM / Windows Update / Mídia." "Ativar" $cWarn { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-SettingsRow $p3 532 88 "Aplicativo Oficial da GPU" "Detecta e instala NVIDIA, AMD Radeon ou Intel." "Detectar" $cSky { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    # Pagina 4: Lojas
    $p4 = $micaPages["Lojas"]
    $h4 = New-Object System.Windows.Forms.Label; $h4.Text = "Lojas e Plataformas de Jogos"; $h4.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold); $h4.ForeColor = $cText; $h4.AutoSize = $true; $h4.Location = New-Object System.Drawing.Point(0, 0); $p4.Controls.Add($h4)
    $mcStores = [ordered]@{ "Steam (Valve)" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App (Electronic Arts)" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net (Blizzard)" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $mcStoreChks = @(); $si = 0
    foreach ($sn in $mcStores.Keys) {
        $si++
        $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = "   $sn"; $ck.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.BackColor = $cRow; $ck.Padding = New-Object System.Windows.Forms.Padding(14, 0, 0, 0)
        $ck.Location = New-Object System.Drawing.Point(0, (44 + (($si - 1) * 74))); $ck.Size = New-Object System.Drawing.Size(546, 64); $ck.Tag = $mcStores[$sn]; $ck.Cursor = "Hand"
        $mcStoreChks += $ck; $p4.Controls.Add($ck)
    }
    $chkMcAllSt = New-Object System.Windows.Forms.CheckBox; $chkMcAllSt.Text = "Selecionar todas as lojas"; $chkMcAllSt.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $chkMcAllSt.ForeColor = $cSky; $chkMcAllSt.AutoSize = $true; $chkMcAllSt.Location = New-Object System.Drawing.Point(4, 502); $chkMcAllSt.Add_CheckedChanged({ foreach ($c in $mcStoreChks) { $c.Checked = $this.Checked } }); $p4.Controls.Add($chkMcAllSt)
    $btnMcSt = New-Object System.Windows.Forms.Button; $btnMcSt.Text = "Instalar Lojas Selecionadas"; $btnMcSt.Location = New-Object System.Drawing.Point(0, 542); $btnMcSt.Size = New-Object System.Drawing.Size(546, 54); $btnMcSt.FlatStyle = "Flat"; $btnMcSt.FlatAppearance.BorderSize = 0; $btnMcSt.BackColor = $cSky; $btnMcSt.ForeColor = $cRail; $btnMcSt.Font = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold); $btnMcSt.Cursor = "Hand"
    $btnMcSt.Add_Click({
        $sel = @($mcStoreChks | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $p4.Controls.Add($btnMcSt)

    # Pagina 5: Sistema & Personalizada
    $p5 = $micaPages["Sistema"]
    $h5 = New-Object System.Windows.Forms.Label; $h5.Text = "Sistema, Drivers e Seleção Personalizada"; $h5.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold); $h5.ForeColor = $cText; $h5.AutoSize = $true; $h5.Location = New-Object System.Drawing.Point(0, 0); $p5.Controls.Add($h5)
    Add-SettingsRow $p5 42  96 "Windows Update" "Verifica, baixa e instala atualizações acumulativas do Windows." "Atualizar" $cSky { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-SettingsRow $p5 148 96 "Atualização de Drivers" "Busca e instala drivers disponíveis via Windows Update." "Buscar Drivers" $cMint { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-SettingsRow $p5 254 96 "Backup de Drivers" "Exporta todos os drivers de terceiros antes de formatar." "Fazer Backup" $cMint { Start-DriversBackup }
    Add-SettingsRow $p5 360 96 "Restaurar Drivers" "Reinstala drivers salvos a partir de uma pasta de backup." "Restaurar" $cWarn { Start-DriversRestore }
    Add-SettingsRow $p5 466 112 "Instalação Personalizada Total (21 Módulos)" "Abre o seletor completo para combinar programas, runtimes, lojas e updates." "Abrir Matriz" $cSky {
        $mM = New-Object System.Windows.Forms.Form; $mM.ClientSize = New-Object System.Drawing.Size(470, 540); $mM.StartPosition = "CenterParent"; $mM.FormBorderStyle = "None"; $mM.BackColor = $cRail; $mM.ForeColor = $cText
        $bC = New-Object System.Windows.Forms.Button; $bC.Text = "✕"; $bC.Size = New-Object System.Drawing.Size(42, 32); $bC.Location = New-Object System.Drawing.Point(428, 0); $bC.FlatStyle = "Flat"; $bC.FlatAppearance.BorderSize = 0; $bC.ForeColor = $cText; $bC.Add_Click({ $mM.Close() }); $mM.Controls.Add($bC)
        $lT = New-Object System.Windows.Forms.Label; $lT.Text = "Seleção Personalizada (21 Módulos):"; $lT.Font = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold); $lT.ForeColor = $cSky; $lT.AutoSize = $true; $lT.Location = New-Object System.Drawing.Point(18, 14); $mM.Controls.Add($lT)
        $allItems = [ordered]@{ "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner"); "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"; "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"; ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"; "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"; "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy"); "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App"); "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate" }
        $cList = @(); $ix = 0; foreach ($in in $allItems.Keys) { $ix++; $cI = ($ix - 1) % 2; $rI = [Math]::Floor(($ix - 1) / 2); $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = $in; $ck.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.Size = New-Object System.Drawing.Size(205, 28); $ck.Location = New-Object System.Drawing.Point((22 + ($cI * 220)), (52 + ($rI * 36))); $ck.Tag = $allItems[$in]; $cList += $ck; $mM.Controls.Add($ck) }
        $ckAll = New-Object System.Windows.Forms.CheckBox; $ckAll.Text = "Marcar / Desmarcar Todos"; $ckAll.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ckAll.AutoSize = $true; $ckAll.Location = New-Object System.Drawing.Point(255, 444); $ckAll.ForeColor = $cMint; $ckAll.Add_CheckedChanged({ foreach ($c in $cList) { $c.Checked = $this.Checked } }); $mM.Controls.Add($ckAll)
        $bOk = New-Object System.Windows.Forms.Button; $bOk.Text = "Instalar Selecionados"; $bOk.Size = New-Object System.Drawing.Size(420, 44); $bOk.Location = New-Object System.Drawing.Point(25, 478); $bOk.FlatStyle = "Flat"; $bOk.FlatAppearance.BorderSize = 0; $bOk.BackColor = $cSky; $bOk.ForeColor = $cRail; $bOk.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
        $bOk.Add_Click({ $sel = @($cList | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }; $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }; $mM.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count })
        $mM.Controls.Add($bOk); [void]$mM.ShowDialog($form); $mM.Dispose()
    }

    Show-MicaPage "Inicio"

    # COLUNA 3: PAINEL INSPETOR DIREITO (X=780..1148, Y=16..664) — LOG E CONTROLES NA DIREITA!
    $inspector = New-Object System.Windows.Forms.Panel; $inspector.Location = New-Object System.Drawing.Point(780, 16); $inspector.Size = New-Object System.Drawing.Size(368, 648); $inspector.BackColor = $cCard; $form.Controls.Add($inspector)
    $inspector.Add_Paint({ $g = $_.Graphics; $p = New-Object System.Drawing.Pen($cBorder, 1.2); $g.DrawRectangle($p, 0, 0, 367, 647); $p.Dispose() })

    $bMin = New-Object System.Windows.Forms.Button; $bMin.Text = "—"; $bMin.Size = New-Object System.Drawing.Size(36, 28); $bMin.Location = New-Object System.Drawing.Point(292, 4); $bMin.FlatStyle = "Flat"; $bMin.FlatAppearance.BorderSize = 0; $bMin.ForeColor = $cText; $bMin.Add_Click({ $form.WindowState = "Minimized" }); $inspector.Controls.Add($bMin)
    $bCls = New-Object System.Windows.Forms.Button; $bCls.Text = "✕"; $bCls.Size = New-Object System.Drawing.Size(36, 28); $bCls.Location = New-Object System.Drawing.Point(328, 4); $bCls.FlatStyle = "Flat"; $bCls.FlatAppearance.BorderSize = 0; $bCls.ForeColor = $cText; $bCls.Add_MouseEnter({ $this.BackColor = $cErr }); $bCls.Add_MouseLeave({ $this.BackColor = $cCard }); $bCls.Add_Click({ $form.Close() }); $inspector.Controls.Add($bCls)

    $lblInsp1 = New-Object System.Windows.Forms.Label; $lblInsp1.Text = "Status da Execução"; $lblInsp1.Font = New-Object System.Drawing.Font("Segoe UI", 10.5, [System.Drawing.FontStyle]::Bold); $lblInsp1.ForeColor = $cText; $lblInsp1.AutoSize = $true; $lblInsp1.Location = New-Object System.Drawing.Point(14, 12); $inspector.Controls.Add($lblInsp1)
    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "Pronto para iniciar."; $lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = $cSky; $lblStatus.Location = New-Object System.Drawing.Point(14, 38); $lblStatus.Size = New-Object System.Drawing.Size(340, 20); $inspector.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(14, 64); $progressBarBg.Size = New-Object System.Drawing.Size(340, 8); $progressBarBg.BackColor = $cRail; $inspector.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = $cSky; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-80, 0); $progressPulse.Size = New-Object System.Drawing.Size(80, 8); $progressPulse.BackColor = $cMint; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $lblRuntimeMica = New-Object System.Windows.Forms.Label; $lblRuntimeMica.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeMica.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblRuntimeMica.ForeColor = $cMint; $lblRuntimeMica.AutoSize = $true; $lblRuntimeMica.Location = New-Object System.Drawing.Point(14, 82); $inspector.Controls.Add($lblRuntimeMica)

    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(14, 110); $chkReiniciar.ForeColor = $cWarn; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $inspector.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(108, 110); $chkDesligar.ForeColor = $cErr; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $inspector.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair ao fim"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(198, 110); $chkSair.ForeColor = $cText; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $inspector.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Relatório HTML"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(14, 136); $chkRelatorio.ForeColor = $cSky; $inspector.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo Teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(142, 136); $chkTeste.ForeColor = $cMint; $inspector.Controls.Add($chkTeste)

    $lblInsp2 = New-Object System.Windows.Forms.Label; $lblInsp2.Text = "Registro de Atividade"; $lblInsp2.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold); $lblInsp2.ForeColor = $cMuted; $lblInsp2.AutoSize = $true; $lblInsp2.Location = New-Object System.Drawing.Point(14, 168); $inspector.Controls.Add($lblInsp2)
    $bMcErr = New-Object System.Windows.Forms.Button; $bMcErr.Text = "Erros"; $bMcErr.Size = New-Object System.Drawing.Size(64, 24); $bMcErr.Location = New-Object System.Drawing.Point(290, 164); $bMcErr.FlatStyle = "Flat"; $bMcErr.FlatAppearance.BorderSize = 1; $bMcErr.FlatAppearance.BorderColor = $cBorder; $bMcErr.BackColor = $cRow; $bMcErr.ForeColor = $cSky; $bMcErr.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Bold); $bMcErr.Add_Click({ Open-TabelaDeErros }); $inspector.Controls.Add($bMcErr)

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(14, 194); $logContainer.Size = New-Object System.Drawing.Size(340, 440); $logContainer.BackColor = $cRail; $logContainer.BorderStyle = "FixedSingle"; $inspector.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(8, 8); $logBox.Size = New-Object System.Drawing.Size(308, 422); $logBox.BackColor = $cRail; $logBox.ForeColor = $cText; $logBox.Font = New-Object System.Drawing.Font("Consolas", 8.8, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = "None"; $logContainer.Controls.Add($logBox)
    Initialize-LogErroClique

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(322, 0); $customScrollBg.Size = New-Object System.Drawing.Size(16, 440); $customScrollBg.BackColor = $cRow; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(2, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 434); $customScrollThumb.BackColor = $cSky; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    function Update-MicaNet {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object { $_.OperationalStatus -eq 'Up' -and $_.NetworkInterfaceType -ne 'Loopback' -and $_.NetworkInterfaceType -ne 'Tunnel' -and $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth' }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq 'Ethernet' } | Select-Object -First 1
            if ($eth) { $mbps = [Math]::Round($eth.Speed / 1000000); $lblMicaNet.Text = "● Ethernet ($mbps Mbps)"; $lblMicaNet.ForeColor = $cMint }
            elseif ($nics) { $lblMicaNet.Text = "▲ Wi-Fi Ativo"; $lblMicaNet.ForeColor = $cWarn }
            else { $lblMicaNet.Text = "✕ Sem Rede"; $lblMicaNet.ForeColor = $cErr }
        } catch {}
    }
    Update-MicaNet

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -80
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) { $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)); Update-CustomProgress $global:progressVal }
            $progressPulse.Visible = $true; $global:pulsePos += 14; if ($global:pulsePos -gt 340) { $global:pulsePos = -80 }; $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    }); $animTimer.Start()
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2500; $netTimer.Add_Tick({ Update-MicaNet }); $netTimer.Start()
    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800; $timer.Add_Tick({ Invoke-TickTarefas }); $timer.Start()
    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    $UI = @{ ProgressWidth = 340; LogLineMin = 14; ThumbMin = 26; DlgBack = $cRail; DlgPanel = $cCard; DlgBtn = $cRow; DlgHover = $cHover; DlgFore = $cText; DlgMuted = $cMuted; DlgAccent = $cSky; BarStart = $cSky; StatusBatch = $cSky; StatusSingle = $cMint; StatusOk = $cMint; StatusErr = $cErr; BarOk = $cMint; BarErr = $cErr }
    $lblRuntime = $lblRuntimeMica; $global:appStartTime = Get-Date
    $form.Show(); Update-CustomScroll; Invoke-ChecagemInicial
    Reflow-Lojas $mcStoreChks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form); Invoke-AoEncerrar
    $netTimer.Dispose(); $animTimer.Dispose(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'MATRIX') {
    # =================================================================
    # MODO 8: ROOT SHELL // SPLIT HORIZONTAL CLI (LOG NA METADE SUPERIOR!)
    # Layout exclusivo:
    # - Metade Superior (Y=32..326): Terminal STDOUT Full-Width + Progresso ASCII
    # - Faixa Central (Y=332..368): Atalhos de Linha de Comando [F1..F6]
    # - Metade Inferior Esquerda (0..260): Arvore de Diretorios /root/...
    # - Metade Inferior Direita (268..1140): Scripts Executaveis & Flags
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $cBg     = [System.Drawing.Color]::FromArgb(0, 0, 0)
    $cDark   = [System.Drawing.Color]::FromArgb(3, 14, 6)
    $cCell   = [System.Drawing.Color]::FromArgb(6, 24, 10)
    $cHover  = [System.Drawing.Color]::FromArgb(12, 48, 20)
    $cBorder = [System.Drawing.Color]::FromArgb(0, 140, 38)
    $cGreen  = [System.Drawing.Color]::FromArgb(0, 255, 65)
    $cLime   = [System.Drawing.Color]::FromArgb(134, 239, 172)
    $cWarn   = [System.Drawing.Color]::FromArgb(250, 204, 21)
    $cErr    = [System.Drawing.Color]::FromArgb(255, 51, 85)

    # Splash Matrix Rain
    $splash = New-Object System.Windows.Forms.Form; $splash.ClientSize = New-Object System.Drawing.Size(480, 220); $splash.StartPosition = "CenterScreen"; $splash.FormBorderStyle = "None"; $splash.BackColor = $cBg; $splash.Opacity = 0.0
    $global:mxSp = 0
    $splash.Add_Paint({
        $g = $_.Graphics; $st = $global:mxSp; $f = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $b1 = New-Object System.Drawing.SolidBrush($cGreen); $b2 = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(90, 0, 255, 65))
        for ($c = 0; $c -lt 24; $c++) { $rx = 12 + ($c * 19); $ry = (($st * 15) + ($c * 31)) % 200; $g.DrawString($(if ((($c + $st) % 2) -eq 0) { "1" } else { "0" }), $f, $b1, $rx, $ry); if ($ry -gt 16) { $g.DrawString("0", $f, $b2, $rx, ($ry - 16)) } }
        $f.Dispose(); $b1.Dispose(); $b2.Dispose()
        $pF = New-Object System.Drawing.Pen($cGreen, 1.5); $g.DrawRectangle($pF, 0, 0, 479, 219); $pF.Dispose()
    })
    $lX1 = New-Object System.Windows.Forms.Label; $lX1.Text = "ROOT@SHELL:~# // MATRIX TERMINAL"; $lX1.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold); $lX1.ForeColor = $cGreen; $lX1.BackColor = $cBg; $lX1.TextAlign = "MiddleCenter"; $lX1.Size = New-Object System.Drawing.Size(420, 28); $lX1.Location = New-Object System.Drawing.Point(30, 86); $splash.Controls.Add($lX1)
    $lX2 = New-Object System.Windows.Forms.Label; $lX2.Text = "SPLIT-SCREEN CLI • ELSON ($VersaoAtual)"; $lX2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lX2.ForeColor = $cLime; $lX2.BackColor = $cBg; $lX2.TextAlign = "MiddleCenter"; $lX2.Size = New-Object System.Drawing.Size(420, 20); $lX2.Location = New-Object System.Drawing.Point(30, 118); $splash.Controls.Add($lX2)
    $spT = New-Object System.Windows.Forms.Timer; $spT.Interval = 22
    $spT.Add_Tick({ $global:mxSp++; if ($splash.Opacity -lt 1.0) { $splash.Opacity = [Math]::Min(1.0, $splash.Opacity + 0.15) }; $splash.Invalidate(); if ($global:mxSp -ge 34) { $spT.Stop(); $splash.Close() } })
    $splash.Add_Shown({ $spT.Start() }); [void]$splash.ShowDialog(); $spT.Dispose(); $splash.Dispose()

    $form = New-Object System.Windows.Forms.Form; $form.Icon = [System.Drawing.SystemIcons]::Application; $form.Text = "ROOT@SHELL:~# ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1140, 680); $form.StartPosition = "CenterScreen"; $form.FormBorderStyle = "None"; $form.BackColor = $cBg; $form.ForeColor = $cGreen; $form.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold)

    # TOP CLI BAR
    $global:mouseOffset = $null
    $topCli = New-Object System.Windows.Forms.Panel; $topCli.Location = New-Object System.Drawing.Point(0, 0); $topCli.Size = New-Object System.Drawing.Size(1140, 30); $topCli.BackColor = $cDark; $form.Controls.Add($topCli)
    $topCli.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $topCli.Add_MouseMove({ if ($_.Button -eq "Left" -and $global:mouseOffset) { $p = [System.Windows.Forms.Control]::MousePosition; $p.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y); $form.Location = $p } })
    $lblCli = New-Object System.Windows.Forms.Label; $lblCli.Text = "root@elson-bancada:~# ./assistente_formatacao.sh --ver=$VersaoAtual --os=`"$WinNome`""; $lblCli.ForeColor = $cGreen; $lblCli.AutoSize = $true; $lblCli.Location = New-Object System.Drawing.Point(10, 7); $topCli.Controls.Add($lblCli)
    $bMin = New-Object System.Windows.Forms.Button; $bMin.Text = "_"; $bMin.Size = New-Object System.Drawing.Size(36, 30); $bMin.Location = New-Object System.Drawing.Point(1064, 0); $bMin.FlatStyle = "Flat"; $bMin.FlatAppearance.BorderSize = 0; $bMin.ForeColor = $cGreen; $bMin.Add_Click({ $form.WindowState = "Minimized" }); $topCli.Controls.Add($bMin)
    $bCls = New-Object System.Windows.Forms.Button; $bCls.Text = "X"; $bCls.Size = New-Object System.Drawing.Size(40, 30); $bCls.Location = New-Object System.Drawing.Point(1100, 0); $bCls.FlatStyle = "Flat"; $bCls.FlatAppearance.BorderSize = 0; $bCls.ForeColor = $cErr; $bCls.Add_Click({ $form.Close() }); $topCli.Controls.Add($bCls)

    # METADE SUPERIOR: STDOUT TERMINAL FULL-WIDTH (Y=34..324)
    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "[STATUS] Aguardando comando no terminal..."; $lblStatus.ForeColor = $cLime; $lblStatus.Location = New-Object System.Drawing.Point(12, 36); $lblStatus.Size = New-Object System.Drawing.Size(760, 18); $form.Controls.Add($lblStatus)
    $lblRuntimeMx = New-Object System.Windows.Forms.Label; $lblRuntimeMx.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeMx.ForeColor = $cGreen; $lblRuntimeMx.AutoSize = $true; $lblRuntimeMx.Location = New-Object System.Drawing.Point(820, 36); $form.Controls.Add($lblRuntimeMx)

    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(12, 58); $progressBarBg.Size = New-Object System.Drawing.Size(1116, 8); $progressBarBg.BackColor = $cCell; $form.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = $cGreen; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-140, 0); $progressPulse.Size = New-Object System.Drawing.Size(140, 8); $progressPulse.BackColor = $cLime; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(12, 72); $logContainer.Size = New-Object System.Drawing.Size(1116, 250); $logContainer.BackColor = $cBg; $logContainer.BorderStyle = "FixedSingle"; $form.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(8, 6); $logBox.Size = New-Object System.Drawing.Size(1082, 236); $logBox.BackColor = $cBg; $logBox.ForeColor = $cGreen; $logBox.Font = New-Object System.Drawing.Font("Consolas", 9.2, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = "None"; $logContainer.Controls.Add($logBox)
    Initialize-LogErroClique

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(1098, 0); $customScrollBg.Size = New-Object System.Drawing.Size(16, 250); $customScrollBg.BackColor = $cDark; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(2, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 244); $customScrollThumb.BackColor = $cGreen; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    # FAIXA CENTRAL DE ATALHOS CLI (Y=330..368)
    $cliStrip = New-Object System.Windows.Forms.Panel; $cliStrip.Location = New-Object System.Drawing.Point(12, 330); $cliStrip.Size = New-Object System.Drawing.Size(1116, 38); $cliStrip.BackColor = $cDark; $form.Controls.Add($cliStrip)
    function Add-FKey([int]$X, [int]$W, [string]$Txt, [System.Drawing.Color]$Col, [scriptblock]$Act) {
        $b = New-Object System.Windows.Forms.Button; $b.Text = $Txt; $b.Location = New-Object System.Drawing.Point($X, 4); $b.Size = New-Object System.Drawing.Size($W, 30); $b.FlatStyle = "Flat"; $b.FlatAppearance.BorderSize = 1; $b.FlatAppearance.BorderColor = $Col; $b.BackColor = $cCell; $b.ForeColor = $Col; $b.Cursor = "Hand"; $b.Tag = $Act
        $b.Add_Click({ try { & $this.Tag } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } }); $cliStrip.Controls.Add($b)
    }
    Add-FKey 6   196 "[F1] TUDO + OFFICE" $cGreen { Start-Task "TUDO com Office" (Lote @((Passo 1 5 "Chrome" (W "Google.Chrome")),(Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 5 5 "Office" "Install-OfficeDeployment"))) -total 5 }
    Add-FKey 208 176 "[F2] SEM MSI (4x)" $cLime { Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @((Passo 1 4 "Chrome" (W "Google.Chrome")),(Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 4 "Office" "Install-OfficeDeployment"))) -total 4 }
    Add-FKey 390 176 "[F3] ESSENCIAL 3x" $cLime { Start-Task "TUDO Sem MSI e sem Office" (Lote @((Passo 1 3 "Chrome" (W "Google.Chrome")),(Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 3 "WinRAR" (W "RARLab.WinRAR")))) -total 3 }
    Add-FKey 572 176 "[F4] KIT GAMER 8x" $cGreen { Start-Task "Kit Gamer" (Lote @((Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),(Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),(Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),(Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),(Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),(Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),(Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'"))) -total 8 }
    Add-FKey 754 114 "[WIN_AT]" $cWarn { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru }
    Add-FKey 874 114 "[OFF_AT]" $cWarn { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru }
    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "[EXIT]"; $sair.Location = New-Object System.Drawing.Point(994, 4); $sair.Size = New-Object System.Drawing.Size(114, 30); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cErr; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Cursor = "Hand"; $sair.Add_Click({ $form.Close() }); $cliStrip.Controls.Add($sair)

    # METADE INFERIOR: ARVORE DE DIRETORIOS (ESQUERDA) + SCRIPTS & FLAGS (DIREITA)
    $dirPane = New-Object System.Windows.Forms.Panel; $dirPane.Location = New-Object System.Drawing.Point(12, 376); $dirPane.Size = New-Object System.Drawing.Size(266, 292); $dirPane.BackColor = $cDark; $dirPane.BorderStyle = "FixedSingle"; $form.Controls.Add($dirPane)
    $lDir = New-Object System.Windows.Forms.Label; $lDir.Text = "DIRECTORY TREE (/root)"; $lDir.ForeColor = $cLime; $lDir.Location = New-Object System.Drawing.Point(10, 8); $lDir.AutoSize = $true; $dirPane.Controls.Add($lDir)

    $mxViews = @{}; $mxBtns = @{}
    function Select-MxDir([string]$K) {
        foreach ($k in $mxViews.Keys) {
            $a = ($k -eq $K); $mxViews[$k].Visible = $a
            if ($a) { $mxBtns[$k].BackColor = $cGreen; $mxBtns[$k].ForeColor = $cBg } else { $mxBtns[$k].BackColor = $cCell; $mxBtns[$k].ForeColor = $cGreen }
        }
    }
    $dirs = @(
        @{ K = "Apps";   T = "├── /bin/apps (7)";     Y = 34 },
        @{ K = "Gamer";  T = "├── /opt/gamer (6)";    Y = 76 },
        @{ K = "Lojas";  T = "├── /var/stores (8)";   Y = 118 },
        @{ K = "Sys";    T = "└── /sbin/system (5)";  Y = 160 }
    )
    foreach ($d in $dirs) {
        $b = New-Object System.Windows.Forms.Button; $b.Text = $d.T; $b.Location = New-Object System.Drawing.Point(10, $d.Y); $b.Size = New-Object System.Drawing.Size(244, 36); $b.FlatStyle = "Flat"; $b.FlatAppearance.BorderSize = 1; $b.FlatAppearance.BorderColor = $cBorder; $b.TextAlign = "MiddleLeft"; $b.Cursor = "Hand"; $b.Tag = $d.K
        $b.Add_Click({ Select-MxDir $this.Tag }); $dirPane.Controls.Add($b); $mxBtns[$d.K] = $b

        $vp = New-Object System.Windows.Forms.Panel; $vp.Location = New-Object System.Drawing.Point(286, 376); $vp.Size = New-Object System.Drawing.Size(842, 232); $vp.BackColor = $cDark; $vp.BorderStyle = "FixedSingle"; $vp.Visible = $false; $form.Controls.Add($vp); $mxViews[$d.K] = $vp
    }
    $lblMxNet = New-Object System.Windows.Forms.Label; $lblMxNet.Text = "eth0: probing..."; $lblMxNet.ForeColor = $cGreen; $lblMxNet.Location = New-Object System.Drawing.Point(10, 214); $lblMxNet.Size = New-Object System.Drawing.Size(244, 20); $dirPane.Controls.Add($lblMxNet)
    $bMxErr = New-Object System.Windows.Forms.Button; $bMxErr.Text = "./show_errors.sh"; $bMxErr.Location = New-Object System.Drawing.Point(10, 244); $bMxErr.Size = New-Object System.Drawing.Size(244, 34); $bMxErr.FlatStyle = "Flat"; $bMxErr.FlatAppearance.BorderSize = 1; $bMxErr.FlatAppearance.BorderColor = $cLime; $bMxErr.BackColor = $cCell; $bMxErr.ForeColor = $cLime; $bMxErr.Add_Click({ Open-TabelaDeErros }); $dirPane.Controls.Add($bMxErr)

    # Barra fixa de Flags CLI na base direita (Y=614..668)
    $flagBar = New-Object System.Windows.Forms.Panel; $flagBar.Location = New-Object System.Drawing.Point(286, 614); $flagBar.Size = New-Object System.Drawing.Size(842, 54); $flagBar.BackColor = $cDark; $flagBar.BorderStyle = "FixedSingle"; $form.Controls.Add($flagBar)
    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "--reboot"; $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(14, 16); $chkReiniciar.ForeColor = $cWarn; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $flagBar.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "--shutdown"; $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(130, 16); $chkDesligar.ForeColor = $cErr; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $flagBar.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "--exit"; $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(260, 16); $chkSair.ForeColor = $cGreen; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $flagBar.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "--html-report"; $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(360, 16); $chkRelatorio.ForeColor = $cLime; $flagBar.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "--dry-run (teste)"; $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(510, 16); $chkTeste.ForeColor = $cWarn; $flagBar.Controls.Add($chkTeste)

    function Add-CliCmd($Pane, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$CmdTxt, [scriptblock]$Act) {
        $b = New-Object System.Windows.Forms.Button; $b.Text = "> $CmdTxt"; $b.Location = New-Object System.Drawing.Point($X, $Y); $b.Size = New-Object System.Drawing.Size($W, $H); $b.FlatStyle = "Flat"; $b.FlatAppearance.BorderSize = 1; $b.FlatAppearance.BorderColor = $cBorder; $b.BackColor = $cCell; $b.ForeColor = $cGreen; $b.TextAlign = "MiddleLeft"; $b.Cursor = "Hand"; $b.Tag = $Act
        $b.Add_MouseEnter({ $this.BackColor = $cHover }); $b.Add_MouseLeave({ $this.BackColor = $cCell })
        $b.Add_Click({ try { & $this.Tag } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } }); $Pane.Controls.Add($b)
    }

    # Dir 1: /bin/apps
    $va = $mxViews["Apps"]
    Add-CliCmd $va 12 12 400 44 "install_chrome.sh --pin-taskbar" { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-CliCmd $va 426 12 400 44 "install_winrar.sh --auto-key" { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-CliCmd $va 12 66 400 44 "install_afterburner.sh --gpu-osd" { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-CliCmd $va 426 66 400 44 "install_adobe_reader_x64.sh" { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-CliCmd $va 12 120 400 44 "install_sumatra_pdf_lite.sh" { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-CliCmd $va 426 120 400 44 "deploy_office_365.sh --shortcuts" { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-CliCmd $va 12 174 814 44 "create_office_desktop_shortcuts.sh" { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    # Dir 2: /opt/gamer
    $vg = $mxViews["Gamer"]
    Add-CliCmd $vg 12 14 400 62 "powercfg_ultimate_performance.sh" { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-CliCmd $vg 426 14 400 62 "install_vcredist_aio_x64_x86.sh" { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-CliCmd $vg 12 86 400 62 "install_directx_runtimes.sh" { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-CliCmd $vg 426 86 400 62 "install_dotnet_desktop_8.sh" { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-CliCmd $vg 12 158 400 62 "enable_netfx3_dism.sh" { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-CliCmd $vg 426 158 400 62 "autodetect_gpu_suite.sh" { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    # Dir 3: /var/stores
    $vl = $mxViews["Lojas"]
    $mxStores = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $mxStoreChks = @(); $si = 0
    foreach ($sn in $mxStores.Keys) {
        $si++; $c = ($si - 1) % 3; $r = [Math]::Floor(($si - 1) / 3)
        $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = " $sn"; $ck.ForeColor = $cGreen; $ck.BackColor = $cCell; $ck.Padding = New-Object System.Windows.Forms.Padding(10, 0, 0, 0)
        $ck.Location = New-Object System.Drawing.Point((12 + ($c * 274)), (14 + ($r * 66))); $ck.Size = New-Object System.Drawing.Size(264, 54); $ck.Tag = $mxStores[$sn]; $ck.Cursor = "Hand"
        $mxStoreChks += $ck; $vl.Controls.Add($ck)
    }
    $chkMxAllSt = New-Object System.Windows.Forms.CheckBox; $chkMxAllSt.Text = "select --all"; $chkMxAllSt.ForeColor = $cLime; $chkMxAllSt.AutoSize = $true; $chkMxAllSt.Location = New-Object System.Drawing.Point(16, 168); $chkMxAllSt.Add_CheckedChanged({ foreach ($c in $mxStoreChks) { $c.Checked = $this.Checked } }); $vl.Controls.Add($chkMxAllSt)
    $btnMxSt = New-Object System.Windows.Forms.Button; $btnMxSt.Text = "./install_selected_launchers.sh"; $btnMxSt.Location = New-Object System.Drawing.Point(286, 156); $btnMxSt.Size = New-Object System.Drawing.Size(540, 54); $btnMxSt.FlatStyle = "Flat"; $btnMxSt.FlatAppearance.BorderSize = 0; $btnMxSt.BackColor = $cGreen; $btnMxSt.ForeColor = $cBg; $btnMxSt.Cursor = "Hand"
    $btnMxSt.Add_Click({
        $sel = @($mxStoreChks | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $vl.Controls.Add($btnMxSt)

    # Dir 4: /sbin/system
    $vs = $mxViews["Sys"]
    Add-CliCmd $vs 12 14 400 62 "run_windows_update.sh" { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-CliCmd $vs 426 14 400 62 "run_driver_update.sh" { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-CliCmd $vs 12 86 400 62 "export_drivers_backup.sh" { Start-DriversBackup }
    Add-CliCmd $vs 426 86 400 62 "restore_drivers_backup.sh" { Start-DriversRestore }
    Add-CliCmd $vs 12 158 814 62 "open_custom_matrix_21_modules.sh" {
        $mX = New-Object System.Windows.Forms.Form; $mX.ClientSize = New-Object System.Drawing.Size(470, 540); $mX.StartPosition = "CenterParent"; $mX.FormBorderStyle = "None"; $mX.BackColor = $cBg; $mX.ForeColor = $cGreen
        $bC = New-Object System.Windows.Forms.Button; $bC.Text = "X"; $bC.Size = New-Object System.Drawing.Size(42, 32); $bC.Location = New-Object System.Drawing.Point(428, 0); $bC.FlatStyle = "Flat"; $bC.FlatAppearance.BorderSize = 0; $bC.ForeColor = $cErr; $bC.Add_Click({ $mX.Close() }); $mX.Controls.Add($bC)
        $lT = New-Object System.Windows.Forms.Label; $lT.Text = "ROOT // CUSTOM MATRIX (21 MODULES):"; $lT.ForeColor = $cGreen; $lT.AutoSize = $true; $lT.Location = New-Object System.Drawing.Point(18, 14); $mX.Controls.Add($lT)
        $allItems = [ordered]@{ "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner"); "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"; "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"; ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"; "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"; "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy"); "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App"); "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate" }
        $cList = @(); $ix = 0; foreach ($in in $allItems.Keys) { $ix++; $cI = ($ix - 1) % 2; $rI = [Math]::Floor(($ix - 1) / 2); $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = $in; $ck.ForeColor = $cGreen; $ck.Size = New-Object System.Drawing.Size(205, 28); $ck.Location = New-Object System.Drawing.Point((22 + ($cI * 220)), (52 + ($rI * 36))); $ck.Tag = $allItems[$in]; $cList += $ck; $mX.Controls.Add($ck) }
        $ckAll = New-Object System.Windows.Forms.CheckBox; $ckAll.Text = "select --all"; $ckAll.AutoSize = $true; $ckAll.Location = New-Object System.Drawing.Point(255, 444); $ckAll.ForeColor = $cLime; $ckAll.Add_CheckedChanged({ foreach ($c in $cList) { $c.Checked = $this.Checked } }); $mX.Controls.Add($ckAll)
        $bOk = New-Object System.Windows.Forms.Button; $bOk.Text = "./exec_selected.sh"; $bOk.Size = New-Object System.Drawing.Size(420, 44); $bOk.Location = New-Object System.Drawing.Point(25, 478); $bOk.FlatStyle = "Flat"; $bOk.FlatAppearance.BorderSize = 0; $bOk.BackColor = $cGreen; $bOk.ForeColor = $cBg
        $bOk.Add_Click({ $sel = @($cList | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }; $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }; $mX.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count })
        $mX.Controls.Add($bOk); [void]$mX.ShowDialog($form); $mX.Dispose()
    }

    Select-MxDir "Apps"

    function Update-MxNet {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object { $_.OperationalStatus -eq 'Up' -and $_.NetworkInterfaceType -ne 'Loopback' -and $_.NetworkInterfaceType -ne 'Tunnel' -and $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth' }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq 'Ethernet' } | Select-Object -First 1
            if ($eth) { $mbps = [Math]::Round($eth.Speed / 1000000); $lblMxNet.Text = "eth0: UP ($mbps Mbps)"; $lblMxNet.ForeColor = $cGreen }
            elseif ($nics) { $lblMxNet.Text = "wlan0: UP (Wi-Fi)"; $lblMxNet.ForeColor = $cWarn }
            else { $lblMxNet.Text = "net: DOWN"; $lblMxNet.ForeColor = $cErr }
        } catch {}
    }
    Update-MxNet

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -140
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) { $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)); Update-CustomProgress $global:progressVal }
            $progressPulse.Visible = $true; $global:pulsePos += 30; if ($global:pulsePos -gt 1116) { $global:pulsePos = -140 }; $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    }); $animTimer.Start()
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2500; $netTimer.Add_Tick({ Update-MxNet }); $netTimer.Start()
    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800; $timer.Add_Tick({ Invoke-TickTarefas }); $timer.Start()
    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    $UI = @{ ProgressWidth = 1116; LogLineMin = 14; ThumbMin = 24; DlgBack = $cBg; DlgPanel = $cDark; DlgBtn = $cCell; DlgHover = $cHover; DlgFore = $cGreen; DlgMuted = $cLime; DlgAccent = $cGreen; BarStart = $cGreen; StatusBatch = $cLime; StatusSingle = $cGreen; StatusOk = $cGreen; StatusErr = $cErr; BarOk = $cGreen; BarErr = $cErr }
    $lblRuntime = $lblRuntimeMx; $global:appStartTime = Get-Date
    $form.Show(); Update-CustomScroll; Invoke-ChecagemInicial
    Reflow-Lojas $mxStoreChks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form); Invoke-AoEncerrar
    $netTimer.Dispose(); $animTimer.Dispose(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'OUTRUN') {
    # =================================================================
    # MODO 9: OUTRUN GRID 1986 // PALCO ASSIMETRICO + CONSOLE TRIPARTIDO
    # Layout exclusivo:
    # - Marquise Superior com Sol Synthwave Centralizado
    # - Palco Central Assimetrico (Hero Esquerdo + Pilha Direita nos pacotes)
    # - Base Tripartida: Chaves Arcade (Esq) | Log & Progresso (Centro) | Botoes Fliperama (Dir)
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    $cBg     = [System.Drawing.Color]::FromArgb(16, 7, 34)
    $cTop    = [System.Drawing.Color]::FromArgb(10, 4, 22)
    $cStage  = [System.Drawing.Color]::FromArgb(25, 12, 50)
    $cCard   = [System.Drawing.Color]::FromArgb(36, 17, 70)
    $cHover  = [System.Drawing.Color]::FromArgb(58, 24, 108)
    $cBorder = [System.Drawing.Color]::FromArgb(150, 40, 156)
    $cPink   = [System.Drawing.Color]::FromArgb(255, 42, 133)
    $cTeal   = [System.Drawing.Color]::FromArgb(0, 245, 212)
    $cGold   = [System.Drawing.Color]::FromArgb(255, 184, 0)
    $cErr    = [System.Drawing.Color]::FromArgb(255, 56, 96)
    $cText   = [System.Drawing.Color]::FromArgb(253, 242, 255)
    $cMuted  = [System.Drawing.Color]::FromArgb(196, 162, 226)

    # Splash Synthwave 1986
    $splash = New-Object System.Windows.Forms.Form; $splash.ClientSize = New-Object System.Drawing.Size(500, 240); $splash.StartPosition = "CenterScreen"; $splash.FormBorderStyle = "None"; $splash.BackColor = $cBg; $splash.Opacity = 0.0
    $global:orSp = 0
    $splash.Add_Paint({
        $g = $_.Graphics; $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $sr = New-Object System.Drawing.Rectangle(205, 16, 90, 90); $sb = New-Object System.Drawing.Drawing2D.LinearGradientBrush($sr, $cGold, $cPink, 90.0); $g.FillEllipse($sb, $sr); $sb.Dispose()
        $cb = New-Object System.Drawing.SolidBrush($cBg); foreach ($y in @(62, 72, 81, 89, 96)) { $g.FillRectangle($cb, 200, $y, 100, 3) }; $cb.Dispose()
        $pg = New-Object System.Drawing.Pen($cPink, 1.3); $g.DrawLine($pg, 0, 106, 500, 106); for ($gx = -160; $gx -le 660; $gx += 60) { $g.DrawLine($pg, 250, 106, $gx, 240) }; $pg.Dispose()
        $pf = New-Object System.Drawing.Pen($cTeal, 1.5); $g.DrawRectangle($pf, 0, 0, 499, 239); $pf.Dispose()
    })
    $lO1 = New-Object System.Windows.Forms.Label; $lO1.Text = "OUTRUN GRID 1986 // ARCADE CABINET"; $lO1.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold); $lO1.ForeColor = $cText; $lO1.BackColor = [System.Drawing.Color]::Transparent; $lO1.TextAlign = "MiddleCenter"; $lO1.Size = New-Object System.Drawing.Size(460, 28); $lO1.Location = New-Object System.Drawing.Point(20, 134); $splash.Controls.Add($lO1)
    $lO2 = New-Object System.Windows.Forms.Label; $lO2.Text = "PALCO ASSIMÉTRICO + DECK TRIPARTIDO • ELSON ($VersaoAtual)"; $lO2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lO2.ForeColor = $cTeal; $lO2.BackColor = [System.Drawing.Color]::Transparent; $lO2.TextAlign = "MiddleCenter"; $lO2.Size = New-Object System.Drawing.Size(460, 20); $lO2.Location = New-Object System.Drawing.Point(20, 168); $splash.Controls.Add($lO2)
    $spT = New-Object System.Windows.Forms.Timer; $spT.Interval = 22
    $spT.Add_Tick({ $global:orSp++; if ($splash.Opacity -lt 1.0) { $splash.Opacity = [Math]::Min(1.0, $splash.Opacity + 0.15) }; if ($global:orSp -ge 34) { $spT.Stop(); $splash.Close() } })
    $splash.Add_Shown({ $spT.Start() }); [void]$splash.ShowDialog(); $spT.Dispose(); $splash.Dispose()

    $form = New-Object System.Windows.Forms.Form; $form.Icon = [System.Drawing.SystemIcons]::Application; $form.Text = "OUTRUN GRID 1986 // ARCADE ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1160, 690); $form.StartPosition = "CenterScreen"; $form.FormBorderStyle = "None"; $form.BackColor = $cBg; $form.ForeColor = $cText

    # MARQUISE ARCADE SUPERIOR
    $global:mouseOffset = $null
    $marquee = New-Object System.Windows.Forms.Panel; $marquee.Location = New-Object System.Drawing.Point(0, 0); $marquee.Size = New-Object System.Drawing.Size(1160, 60); $marquee.BackColor = $cTop; $form.Controls.Add($marquee)
    $marquee.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $marquee.Add_MouseMove({ if ($_.Button -eq "Left" -and $global:mouseOffset) { $p = [System.Windows.Forms.Control]::MousePosition; $p.Offset(-$global:mouseOffset.X, -$global:mouseOffset.Y); $form.Location = $p } })
    $marquee.Add_Paint({
        $g = $_.Graphics; $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $sr = New-Object System.Drawing.Rectangle(555, 6, 48, 48); $sb = New-Object System.Drawing.Drawing2D.LinearGradientBrush($sr, $cGold, $cPink, 90.0); $g.FillEllipse($sb, $sr); $sb.Dispose()
        $pL = New-Object System.Drawing.Pen($cPink, 2); $g.DrawLine($pL, 0, 58, 1160, 58); $pL.Dispose()
    })
    $lblOrTitle = New-Object System.Windows.Forms.Label; $lblOrTitle.Text = "☀ OUTRUN GRID 1986 // ARCADE DEPLOY"; $lblOrTitle.Font = New-Object System.Drawing.Font("Consolas", 12, [System.Drawing.FontStyle]::Bold); $lblOrTitle.ForeColor = $cGold; $lblOrTitle.AutoSize = $true; $lblOrTitle.Location = New-Object System.Drawing.Point(16, 10); $marquee.Controls.Add($lblOrTitle)
    $lblOrSub = New-Object System.Windows.Forms.Label; $lblOrSub.Text = "$WinNome • ELSON ($VersaoAtual)"; $lblOrSub.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblOrSub.ForeColor = $cTeal; $lblOrSub.AutoSize = $true; $lblOrSub.Location = New-Object System.Drawing.Point(18, 34); $marquee.Controls.Add($lblOrSub)

    $lblRuntimeOr = New-Object System.Windows.Forms.Label; $lblRuntimeOr.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"; $lblRuntimeOr.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblRuntimeOr.ForeColor = $cTeal; $lblRuntimeOr.AutoSize = $true; $lblRuntimeOr.Location = New-Object System.Drawing.Point(630, 10); $marquee.Controls.Add($lblRuntimeOr)
    $lblOrNet = New-Object System.Windows.Forms.Label; $lblOrNet.Text = "Rede: verificando..."; $lblOrNet.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblOrNet.ForeColor = $cGold; $lblOrNet.AutoSize = $true; $lblOrNet.Location = New-Object System.Drawing.Point(630, 34); $marquee.Controls.Add($lblOrNet)

    $bMin = New-Object System.Windows.Forms.Button; $bMin.Text = "—"; $bMin.Size = New-Object System.Drawing.Size(40, 32); $bMin.Location = New-Object System.Drawing.Point(1076, 0); $bMin.FlatStyle = "Flat"; $bMin.FlatAppearance.BorderSize = 0; $bMin.ForeColor = $cText; $bMin.Add_Click({ $form.WindowState = "Minimized" }); $marquee.Controls.Add($bMin)
    $bCls = New-Object System.Windows.Forms.Button; $bCls.Text = "✕"; $bCls.Size = New-Object System.Drawing.Size(44, 32); $bCls.Location = New-Object System.Drawing.Point(1116, 0); $bCls.FlatStyle = "Flat"; $bCls.FlatAppearance.BorderSize = 0; $bCls.ForeColor = $cText; $bCls.Add_MouseEnter({ $this.BackColor = $cErr }); $bCls.Add_MouseLeave({ $this.BackColor = $cTop }); $bCls.Add_Click({ $form.Close() }); $marquee.Controls.Add($bCls)

    # PILULAS DE NAVEGACAO SYNTHWAVE
    $orStages = @{}; $orPills = @{}
    function Select-OrStage([string]$K) {
        foreach ($k in $orStages.Keys) {
            $a = ($k -eq $K); $orStages[$k].Visible = $a
            if ($a) { $orPills[$k].BackColor = $cPink; $orPills[$k].ForeColor = [System.Drawing.Color]::White } else { $orPills[$k].BackColor = $cStage; $orPills[$k].ForeColor = $cTeal }
        }
    }
    $pills = @(
        @{ K = "Turbo";   T = "★ TURBO 80s";    X = 14 },
        @{ K = "Apps";    T = "★ SOFTWARES";    X = 244 },
        @{ K = "Gamer";   T = "★ ARCADE GAMER"; X = 474 },
        @{ K = "Lojas";   T = "★ LAUNCHERS";    X = 704 },
        @{ K = "Sistema"; T = "★ SISTEMA";      X = 934 }
    )
    foreach ($pl in $pills) {
        $b = New-Object System.Windows.Forms.Button; $b.Text = $pl.T; $b.Location = New-Object System.Drawing.Point($pl.X, 68); $b.Size = New-Object System.Drawing.Size(212, 34); $b.FlatStyle = "Flat"; $b.FlatAppearance.BorderSize = 1; $b.FlatAppearance.BorderColor = $cPink; $b.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $b.Cursor = "Hand"; $b.Tag = $pl.K
        $b.Add_Click({ Select-OrStage $this.Tag }); $form.Controls.Add($b); $orPills[$pl.K] = $b

        $st = New-Object System.Windows.Forms.Panel; $st.Location = New-Object System.Drawing.Point(14, 110); $st.Size = New-Object System.Drawing.Size(1132, 342); $st.BackColor = $cStage; $st.Visible = $false
        $st.Add_Paint({ $g = $_.Graphics; $p = New-Object System.Drawing.Pen($cBorder, 1.5); $g.DrawRectangle($p, 0, 0, 1131, 341); $p.Dispose() })
        $form.Controls.Add($st); $orStages[$pl.K] = $st
    }

    function Add-ArcadeTile($Stage, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$Title, [string]$Desc, [System.Drawing.Color]$Col, [scriptblock]$Act) {
        $p = New-Object System.Windows.Forms.Panel; $p.Location = New-Object System.Drawing.Point($X, $Y); $p.Size = New-Object System.Drawing.Size($W, $H); $p.BackColor = $cCard; $p.Cursor = "Hand"; $p.Tag = @{ Act = $Act; Col = $Col }
        $p.Add_Paint({
            $g = $_.Graphics; $pen = New-Object System.Drawing.Pen($this.Tag.Col, 1.5); $g.DrawRectangle($pen, 0, 0, ($this.Width - 1), ($this.Height - 1)); $pen.Dispose()
            $br = New-Object System.Drawing.SolidBrush($this.Tag.Col); $g.FillRectangle($br, 0, ($this.Height - 4), $this.Width, 4); $br.Dispose()
        })
        $lt = New-Object System.Windows.Forms.Label; $lt.Text = $Title; $lt.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $lt.ForeColor = $Col; $lt.Location = New-Object System.Drawing.Point(14, 12); $lt.Size = New-Object System.Drawing.Size(($W - 28), 22); $lt.Cursor = "Hand"; $p.Controls.Add($lt)
        $ld = New-Object System.Windows.Forms.Label; $ld.Text = $Desc; $ld.Font = New-Object System.Drawing.Font("Segoe UI", 8.8); $ld.ForeColor = $cText; $ld.Location = New-Object System.Drawing.Point(14, 38); $ld.Size = New-Object System.Drawing.Size(($W - 28), ($H - 48)); $ld.Cursor = "Hand"; $p.Controls.Add($ld)
        $p.Add_MouseEnter({ $this.BackColor = $cHover }); $p.Add_MouseLeave({ if (-not $this.ClientRectangle.Contains($this.PointToClient([System.Windows.Forms.Cursor]::Position))) { $this.BackColor = $cCard } })
        $p.Add_Click({ try { & $this.Tag.Act } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        foreach ($s in @($lt, $ld)) { $s.Add_MouseEnter({ $this.Parent.BackColor = $cHover }); $s.Add_MouseLeave({ $pr = $this.Parent; if (-not $pr.ClientRectangle.Contains($pr.PointToClient([System.Windows.Forms.Cursor]::Position))) { $pr.BackColor = $cCard } }); $s.Add_Click({ try { & $this.Parent.Tag.Act } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } }) }
        $Stage.Controls.Add($p)
    }

    # Stage 1: Turbo 80s (Layout Assimetrico: Hero Esquerdo Gigante + Pilha Direita!)
    $s1 = $orStages["Turbo"]
    Add-ArcadeTile $s1 16 16 480 310 "★ SUPER COMBO: TUDO + OFFICE 365 (5x)" "Implantação completa em lote único:`r`n• Google Chrome (fixado na barra)`r`n• Adobe Acrobat Reader 64-bit`r`n• WinRAR registrado`r`n• MSI Afterburner`r`n• Microsoft Office 365 + Atalhos no Desktop" $cPink {
        Start-Task "TUDO com Office" (Lote @((Passo 1 5 "Chrome" (W "Google.Chrome")),(Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 5 5 "Office" "Install-OfficeDeployment"))) -total 5
    }
    Add-ArcadeTile $s1 512 16  604 94 "INSTALAR TUDO SEM MSI (4x)" "Chrome • Adobe Reader • WinRAR • Office 365 + Atalhos" $cTeal {
        Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @((Passo 1 4 "Chrome" (W "Google.Chrome")),(Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),(Passo 4 4 "Office" "Install-OfficeDeployment"))) -total 4
    }
    Add-ArcadeTile $s1 512 122 296 96 "PACOTE ESSENCIAL (3x)" "Chrome • Adobe • WinRAR" $cGold {
        Start-Task "TUDO Sem MSI e sem Office" (Lote @((Passo 1 3 "Chrome" (W "Google.Chrome")),(Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),(Passo 3 3 "WinRAR" (W "RARLab.WinRAR")))) -total 3
    }
    Add-ArcadeTile $s1 820 122 296 96 "KIT GAMER COMPLETO (8x)" "Energia • MSI • .NET • VC++ • DX • GPU" $cPink {
        Start-Task "Kit Gamer" (Lote @((Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),(Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),(Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),(Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),(Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),(Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),(Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),(Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'"))) -total 8
    }
    Add-ArcadeTile $s1 512 230 296 96 "WINDOWS AT (ATIVAR)" "Ativação digital permanente" $cGold { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru }
    Add-ArcadeTile $s1 820 230 296 96 "OFFICE AT (OHOOK)" "Ativação Ohook do Office" $cTeal { Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru }

    # Stage 2: Softwares
    $s2 = $orStages["Apps"]
    Add-ArcadeTile $s2 16 16  356 146 "GOOGLE CHROME" "Navegador + fixação na Barra de Tarefas" $cPink { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-ArcadeTile $s2 388 16 356 146 "WINRAR + LICENÇA" "Compactador 64-bit com registro automático" $cGold { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-ArcadeTile $s2 760 16 356 146 "MSI AFTERBURNER" "Telemetria e curva de GPU" $cTeal { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-ArcadeTile $s2 16 178 264 148 "ADOBE READER" "Leitor oficial PDF 64-bit" $cErr { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-ArcadeTile $s2 294 178 264 148 "SUMATRA PDF" "Alternativa ultraleve" $cTeal { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-ArcadeTile $s2 572 178 264 148 "OFFICE 365" "Instalação + Atalhos" $cPink { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-ArcadeTile $s2 850 178 266 148 "ATALHOS OFFICE" "Cria pasta no Desktop" $cGold { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    # Stage 3: Arcade Gamer
    $s3 = $orStages["Gamer"]
    Add-ArcadeTile $s3 16 16  356 146 "DESEMPENHO MÁXIMO" "Plano oculto de energia extrema" $cPink { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-ArcadeTile $s3 388 16 356 146 "VISUAL C++ AIO" "Pacotes x64 e x86 (2015-2022)" $cTeal { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-ArcadeTile $s3 760 16 356 146 "DIRECTX RUNTIMES" "Bibliotecas gráficas DirectX" $cGold { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-ArcadeTile $s3 16 178 356 148 ".NET RUNTIME 8" "Desktop Runtime moderno" $cTeal { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-ArcadeTile $s3 388 178 356 148 ".NET FRAMEWORK 3.5" "Ativação via DISM / Update" $cGold { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-ArcadeTile $s3 760 178 356 148 "APP OFICIAL DA GPU" "NVIDIA, AMD ou Intel automático" $cPink { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    # Stage 4: Launchers
    $s4 = $orStages["Lojas"]
    $orStores = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $orStoreChks = @(); $si = 0
    foreach ($sn in $orStores.Keys) {
        $si++; $c = ($si - 1) % 3; $r = [Math]::Floor(($si - 1) / 3)
        $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = "  $sn"; $ck.Font = New-Object System.Drawing.Font("Consolas", 10.5, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.BackColor = $cCard; $ck.Padding = New-Object System.Windows.Forms.Padding(16, 0, 0, 0)
        $ck.Location = New-Object System.Drawing.Point((16 + ($c * 372)), (22 + ($r * 108))); $ck.Size = New-Object System.Drawing.Size(356, 90); $ck.Tag = $orStores[$sn]; $ck.Cursor = "Hand"
        $orStoreChks += $ck; $s4.Controls.Add($ck)
    }
    $chkOrAllSt = New-Object System.Windows.Forms.CheckBox; $chkOrAllSt.Text = "MARCAR TODAS AS LOJAS"; $chkOrAllSt.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $chkOrAllSt.ForeColor = $cTeal; $chkOrAllSt.AutoSize = $true; $chkOrAllSt.Location = New-Object System.Drawing.Point(20, 266); $chkOrAllSt.Add_CheckedChanged({ foreach ($c in $orStoreChks) { $c.Checked = $this.Checked } }); $s4.Controls.Add($chkOrAllSt)
    $btnOrSt = New-Object System.Windows.Forms.Button; $btnOrSt.Text = "★ INSTALAR LOJAS SELECIONADAS"; $btnOrSt.Location = New-Object System.Drawing.Point(388, 250); $btnOrSt.Size = New-Object System.Drawing.Size(728, 66); $btnOrSt.FlatStyle = "Flat"; $btnOrSt.FlatAppearance.BorderSize = 0; $btnOrSt.BackColor = $cPink; $btnOrSt.ForeColor = [System.Drawing.Color]::White; $btnOrSt.Font = New-Object System.Drawing.Font("Consolas", 11, [System.Drawing.FontStyle]::Bold); $btnOrSt.Cursor = "Hand"
    $btnOrSt.Add_Click({
        $sel = @($orStoreChks | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $s4.Controls.Add($btnOrSt)

    # Stage 5: Sistema
    $s5 = $orStages["Sistema"]
    Add-ArcadeTile $s5 16 16  264 310 "WINDOWS UPDATE" "Verifica, baixa e instala atualizações acumulativas do Windows." $cTeal { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-ArcadeTile $s5 294 16 264 310 "DRIVERS UPDATE" "Busca e instala drivers via Windows Update." $cPink { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-ArcadeTile $s5 572 16 264 310 "BACKUP DRIVERS" "Exporta drivers instalados antes de formatar." $cGold { Start-DriversBackup }
    Add-ArcadeTile $s5 850 16 266 310 "RESTAURAR DRIVERS" "Reinstala drivers a partir do backup." $cTeal { Start-DriversRestore }

    # DECK INFERIOR TRIPARTIDO (Y=460..680): CHAVES ESQ | LOG CENTRO | BOTOES DIR
    $deckLeft = New-Object System.Windows.Forms.Panel; $deckLeft.Location = New-Object System.Drawing.Point(14, 460); $deckLeft.Size = New-Object System.Drawing.Size(224, 220); $deckLeft.BackColor = $cStage; $deckLeft.BorderStyle = "FixedSingle"; $form.Controls.Add($deckLeft)
    $lDL = New-Object System.Windows.Forms.Label; $lDL.Text = "CHAVES ARCADE"; $lDL.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lDL.ForeColor = $cGold; $lDL.Location = New-Object System.Drawing.Point(12, 10); $lDL.AutoSize = $true; $deckLeft.Controls.Add($lDL)
    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar ao fim"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(14, 38); $chkReiniciar.ForeColor = $cGold; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $deckLeft.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar ao fim"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(14, 70); $chkDesligar.ForeColor = $cErr; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $deckLeft.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair ao concluir"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(14, 102); $chkSair.ForeColor = $cText; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $deckLeft.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Gerar Relatório"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(14, 134); $chkRelatorio.ForeColor = $cTeal; $deckLeft.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo Teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.8, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(14, 166); $chkTeste.ForeColor = $cPink; $deckLeft.Controls.Add($chkTeste)

    $deckMid = New-Object System.Windows.Forms.Panel; $deckMid.Location = New-Object System.Drawing.Point(246, 460); $deckMid.Size = New-Object System.Drawing.Size(690, 220); $deckMid.BackColor = $cTop; $deckMid.BorderStyle = "FixedSingle"; $form.Controls.Add($deckMid)
    $lblStatus = New-Object System.Windows.Forms.Label; $lblStatus.Text = "INSERT COIN // PRONTO PARA EXECUTAR"; $lblStatus.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $lblStatus.ForeColor = $cTeal; $lblStatus.Location = New-Object System.Drawing.Point(10, 8); $lblStatus.Size = New-Object System.Drawing.Size(668, 18); $deckMid.Controls.Add($lblStatus)
    $progressBarBg = New-Object System.Windows.Forms.Panel; $progressBarBg.Location = New-Object System.Drawing.Point(10, 30); $progressBarBg.Size = New-Object System.Drawing.Size(668, 8); $progressBarBg.BackColor = $cCard; $deckMid.Controls.Add($progressBarBg)
    $progressBarFill = New-Object System.Windows.Forms.Panel; $progressBarFill.Location = New-Object System.Drawing.Point(0, 0); $progressBarFill.Size = New-Object System.Drawing.Size(0, 8); $progressBarFill.BackColor = $cPink; $progressBarBg.Controls.Add($progressBarFill)
    $progressPulse = New-Object System.Windows.Forms.Panel; $progressPulse.Location = New-Object System.Drawing.Point(-110, 0); $progressPulse.Size = New-Object System.Drawing.Size(110, 8); $progressPulse.BackColor = $cTeal; $progressPulse.Visible = $false; $progressBarBg.Controls.Add($progressPulse); $progressPulse.BringToFront()

    $logContainer = New-Object System.Windows.Forms.Panel; $logContainer.Location = New-Object System.Drawing.Point(10, 44); $logContainer.Size = New-Object System.Drawing.Size(668, 166); $logContainer.BackColor = $cTop; $deckMid.Controls.Add($logContainer)
    $logBox = New-Object System.Windows.Forms.TextBox; $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"; $logBox.Location = New-Object System.Drawing.Point(4, 4); $logBox.Size = New-Object System.Drawing.Size(642, 158); $logBox.BackColor = $cTop; $logBox.ForeColor = $cTeal; $logBox.Font = New-Object System.Drawing.Font("Consolas", 8.8, [System.Drawing.FontStyle]::Bold); $logBox.BorderStyle = "None"; $logContainer.Controls.Add($logBox)
    Initialize-LogErroClique

    $customScrollBg = New-Object System.Windows.Forms.Panel; $customScrollBg.Location = New-Object System.Drawing.Point(650, 0); $customScrollBg.Size = New-Object System.Drawing.Size(16, 166); $customScrollBg.BackColor = $cStage; $logContainer.Controls.Add($customScrollBg)
    $customScrollThumb = New-Object System.Windows.Forms.Panel; $customScrollThumb.Location = New-Object System.Drawing.Point(2, 2); $customScrollThumb.Size = New-Object System.Drawing.Size(12, 160); $customScrollThumb.BackColor = $cPink; $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    $deckRight = New-Object System.Windows.Forms.Panel; $deckRight.Location = New-Object System.Drawing.Point(944, 460); $deckRight.Size = New-Object System.Drawing.Size(202, 220); $deckRight.BackColor = $cStage; $deckRight.BorderStyle = "FixedSingle"; $form.Controls.Add($deckRight)
    $bOrCust = New-Object System.Windows.Forms.Button; $bOrCust.Text = "★ MATRIZ 21x"; $bOrCust.Location = New-Object System.Drawing.Point(12, 14); $bOrCust.Size = New-Object System.Drawing.Size(176, 62); $bOrCust.FlatStyle = "Flat"; $bOrCust.FlatAppearance.BorderSize = 0; $bOrCust.BackColor = $cGold; $bOrCust.ForeColor = $cTop; $bOrCust.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $bOrCust.Cursor = "Hand"
    $bOrCust.Add_Click({
        $mO = New-Object System.Windows.Forms.Form; $mO.ClientSize = New-Object System.Drawing.Size(470, 540); $mO.StartPosition = "CenterParent"; $mO.FormBorderStyle = "None"; $mO.BackColor = $cTop; $mO.ForeColor = $cText
        $bC = New-Object System.Windows.Forms.Button; $bC.Text = "✕"; $bC.Size = New-Object System.Drawing.Size(42, 32); $bC.Location = New-Object System.Drawing.Point(428, 0); $bC.FlatStyle = "Flat"; $bC.FlatAppearance.BorderSize = 0; $bC.ForeColor = $cText; $bC.Add_Click({ $mO.Close() }); $mO.Controls.Add($bC)
        $lT = New-Object System.Windows.Forms.Label; $lT.Text = "OUTRUN // MATRIZ 21 MÓDULOS:"; $lT.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $lT.ForeColor = $cGold; $lT.AutoSize = $true; $lT.Location = New-Object System.Drawing.Point(18, 14); $mO.Controls.Add($lT)
        $allItems = [ordered]@{ "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner"); "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"; "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"; ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"; "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"; "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy"); "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App"); "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate" }
        $cList = @(); $ix = 0; foreach ($in in $allItems.Keys) { $ix++; $cI = ($ix - 1) % 2; $rI = [Math]::Floor(($ix - 1) / 2); $ck = New-Object System.Windows.Forms.CheckBox; $ck.Text = $in; $ck.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ck.ForeColor = $cText; $ck.Size = New-Object System.Drawing.Size(205, 28); $ck.Location = New-Object System.Drawing.Point((22 + ($cI * 220)), (52 + ($rI * 36))); $ck.Tag = $allItems[$in]; $cList += $ck; $mO.Controls.Add($ck) }
        $ckAll = New-Object System.Windows.Forms.CheckBox; $ckAll.Text = "Marcar / Desmarcar Todos"; $ckAll.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $ckAll.AutoSize = $true; $ckAll.Location = New-Object System.Drawing.Point(255, 444); $ckAll.ForeColor = $cTeal; $ckAll.Add_CheckedChanged({ foreach ($c in $cList) { $c.Checked = $this.Checked } }); $mO.Controls.Add($ckAll)
        $bOk = New-Object System.Windows.Forms.Button; $bOk.Text = "INICIAR SELEÇÃO"; $bOk.Size = New-Object System.Drawing.Size(420, 44); $bOk.Location = New-Object System.Drawing.Point(25, 478); $bOk.FlatStyle = "Flat"; $bOk.FlatAppearance.BorderSize = 0; $bOk.BackColor = $cPink; $bOk.ForeColor = [System.Drawing.Color]::White; $bOk.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold)
        $bOk.Add_Click({ $sel = @($cList | Where-Object { $_.Checked }); if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }; $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }; $mO.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count })
        $mO.Controls.Add($bOk); [void]$mO.ShowDialog($form); $mO.Dispose()
    })
    $deckRight.Controls.Add($bOrCust)

    $bOrErr = New-Object System.Windows.Forms.Button; $bOrErr.Text = "TABELA DE ERROS"; $bOrErr.Location = New-Object System.Drawing.Point(12, 86); $bOrErr.Size = New-Object System.Drawing.Size(176, 52); $bOrErr.FlatStyle = "Flat"; $bOrErr.FlatAppearance.BorderSize = 1; $bOrErr.FlatAppearance.BorderColor = $cTeal; $bOrErr.BackColor = $cCard; $bOrErr.ForeColor = $cTeal; $bOrErr.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $bOrErr.Cursor = "Hand"; $bOrErr.Add_Click({ Open-TabelaDeErros }); $deckRight.Controls.Add($bOrErr)
    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "QUIT / SAIR"; $sair.Location = New-Object System.Drawing.Point(12, 148); $sair.Size = New-Object System.Drawing.Size(176, 58); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cErr; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $sair.Cursor = "Hand"; $sair.Add_Click({ $form.Close() }); $deckRight.Controls.Add($sair)

    Select-OrStage "Turbo"

    function Update-OrNet {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object { $_.OperationalStatus -eq 'Up' -and $_.NetworkInterfaceType -ne 'Loopback' -and $_.NetworkInterfaceType -ne 'Tunnel' -and $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth' }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq 'Ethernet' } | Select-Object -First 1
            if ($eth) { $mbps = [Math]::Round($eth.Speed / 1000000); $lblOrNet.Text = "● Ethernet ($mbps Mbps)"; $lblOrNet.ForeColor = $cTeal }
            elseif ($nics) { $lblOrNet.Text = "▲ Wi-Fi Ativo"; $lblOrNet.ForeColor = $cGold }
            else { $lblOrNet.Text = "✕ Sem Rede"; $lblOrNet.ForeColor = $cErr }
        } catch {}
    }
    Update-OrNet

    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -110
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 35
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) { $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)); Update-CustomProgress $global:progressVal }
            $progressPulse.Visible = $true; $global:pulsePos += 22; if ($global:pulsePos -gt 668) { $global:pulsePos = -110 }; $progressPulse.Left = $global:pulsePos
        } else { $progressPulse.Visible = $false }
    }); $animTimer.Start()
    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2500; $netTimer.Add_Tick({ Update-OrNet }); $netTimer.Start()
    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800; $timer.Add_Tick({ Invoke-TickTarefas }); $timer.Start()
    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    $UI = @{ ProgressWidth = 668; LogLineMin = 14; ThumbMin = 24; DlgBack = $cTop; DlgPanel = $cStage; DlgBtn = $cCard; DlgHover = $cHover; DlgFore = $cText; DlgMuted = $cMuted; DlgAccent = $cPink; BarStart = $cPink; StatusBatch = $cGold; StatusSingle = $cTeal; StatusOk = $cTeal; StatusErr = $cErr; BarOk = $cTeal; BarErr = $cErr }
    $lblRuntime = $lblRuntimeOr; $global:appStartTime = Get-Date
    $form.Show(); Update-CustomScroll; Invoke-ChecagemInicial
    Reflow-Lojas $orStoreChks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form); Invoke-AoEncerrar
    $netTimer.Dispose(); $animTimer.Dispose(); $timer.Dispose(); $form.Dispose()
} elseif ($ModoExecucao -eq 'HELIX') {
    # =================================================================
    # MODO 10: HELIX CORE // REATOR ORBITAL & BANCADA INVERTIDA
    # Layout totalmente invertido:
    # - Ala Esquerda (Topo ao Rodape): Barra de Progresso no Topo-Esquerda + Log Vertical Full-Height
    # - Topo-Direita: Controles de Janela, Timers e Checkboxes Pos-Conclusao
    # - Centro-Direita: Reator Orbital GDI+ com 5 Satelites + Nucleo Central + Pods Escalonados
    # - Base-Direita: Telemetria de Hardware/Rede + Chaves Instantaneas
    # =================================================================
    Add-Type -AssemblyName System.Windows.Forms
    Initialize-SafeWinForms
    Add-Type -AssemblyName System.Drawing
    [System.Windows.Forms.Application]::EnableVisualStyles()

    if (-not ('HelixGfx' -as [type])) {
        try {
            Add-Type -TypeDefinition @'
using System;
using System.Drawing;
using System.Drawing.Drawing2D;

public static class HelixGfx {
    public static GraphicsPath ChamferRect(Rectangle b, int cut) {
        GraphicsPath p = new GraphicsPath();
        if (cut <= 0) {
            p.AddRectangle(b);
            return p;
        }
        p.AddPolygon(new Point[] {
            new Point(b.X + cut, b.Y),
            new Point(b.Right - cut, b.Y),
            new Point(b.Right, b.Y + cut),
            new Point(b.Right, b.Bottom - cut),
            new Point(b.Right - cut, b.Bottom),
            new Point(b.X + cut, b.Bottom),
            new Point(b.X, b.Bottom - cut),
            new Point(b.X, b.Y + cut)
        });
        p.CloseFigure();
        return p;
    }
}
'@ -ReferencedAssemblies System.Drawing
        } catch {}
    }

    # Paleta Exclusiva Modo 10: Obsidian Void + Amber Gold + Electric Violet + Ice Cyan
    $cBg      = [System.Drawing.Color]::FromArgb(9, 10, 16)
    $cWing    = [System.Drawing.Color]::FromArgb(6, 7, 12)
    $cPanel   = [System.Drawing.Color]::FromArgb(14, 16, 26)
    $cPod     = [System.Drawing.Color]::FromArgb(20, 23, 37)
    $cPodHov  = [System.Drawing.Color]::FromArgb(32, 28, 52)
    $cBorder  = [System.Drawing.Color]::FromArgb(54, 46, 86)
    $cAmber   = [System.Drawing.Color]::FromArgb(255, 176, 32)
    $cViolet  = [System.Drawing.Color]::FromArgb(168, 85, 247)
    $cCyan    = [System.Drawing.Color]::FromArgb(34, 211, 238)
    $cOk      = [System.Drawing.Color]::FromArgb(16, 235, 150)
    $cErr     = [System.Drawing.Color]::FromArgb(255, 56, 96)
    $cText    = [System.Drawing.Color]::FromArgb(245, 246, 252)
    $cMuted   = [System.Drawing.Color]::FromArgb(152, 160, 188)

    # =================================================================
    # SPLASH ORBITAL GDI+ (ANEIS CONTRA-ROTATIVOS + NUCLEO)
    # =================================================================
    $splash = New-Object System.Windows.Forms.Form
    $splash.ClientSize = New-Object System.Drawing.Size(500, 280)
    $splash.StartPosition = "CenterScreen"
    $splash.FormBorderStyle = "None"
    $splash.BackColor = $cBg
    $splash.Opacity = 0.0
    $global:hxStep = 0

    $splash.Add_Paint({
        $g = $_.Graphics
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $st = $global:hxStep
        $cx = 250; $cy = 104

        $pOuter = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(130, 168, 85, 247), 2)
        $pInner = New-Object System.Drawing.Pen($cAmber, 2.5)
        $pCyan  = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(160, 34, 211, 238), 1.5)

        $g.DrawEllipse($pOuter, ($cx - 72), ($cy - 72), 144, 144)
        $g.DrawArc($pInner, ($cx - 54), ($cy - 54), 108, 108, ($st * 9), 220)
        $g.DrawArc($pCyan,  ($cx - 38), ($cy - 38), 76, 76, (360 - ($st * 12)), 250)

        # 5 Orbiting Satellites
        $brSat = New-Object System.Drawing.SolidBrush($cAmber)
        for ($i = 0; $i -lt 5; $i++) {
            $rad = (($st * 5) + ($i * 72)) * [Math]::PI / 180.0
            $sx = $cx + [int]([Math]::Cos($rad) * 72) - 4
            $sy = $cy + [int]([Math]::Sin($rad) * 72) - 4
            $g.FillEllipse($brSat, $sx, $sy, 8, 8)
        }
        $brCore = New-Object System.Drawing.SolidBrush($cViolet)
        $g.FillEllipse($brCore, ($cx - 12), ($cy - 12), 24, 24)

        $pFrame = New-Object System.Drawing.Pen($cAmber, 1.5)
        $g.DrawRectangle($pFrame, 0, 0, 499, 279)

        $pOuter.Dispose(); $pInner.Dispose(); $pCyan.Dispose(); $brSat.Dispose(); $brCore.Dispose(); $pFrame.Dispose()
    })

    $lblSp1 = New-Object System.Windows.Forms.Label; $lblSp1.Text = "HELIX CORE // ORBITAL WORKSTATION"; $lblSp1.Font = New-Object System.Drawing.Font("Consolas", 13, [System.Drawing.FontStyle]::Bold); $lblSp1.ForeColor = $cText; $lblSp1.BackColor = [System.Drawing.Color]::Transparent; $lblSp1.TextAlign = "MiddleCenter"; $lblSp1.Size = New-Object System.Drawing.Size(460, 26); $lblSp1.Location = New-Object System.Drawing.Point(20, 190); $splash.Controls.Add($lblSp1)
    $lblSp2 = New-Object System.Windows.Forms.Label; $lblSp2.Text = "MODO 10 • ARQUITETURA INVERTIDA DE BANCADA"; $lblSp2.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $lblSp2.ForeColor = $cAmber; $lblSp2.BackColor = [System.Drawing.Color]::Transparent; $lblSp2.TextAlign = "MiddleCenter"; $lblSp2.Size = New-Object System.Drawing.Size(460, 18); $lblSp2.Location = New-Object System.Drawing.Point(20, 218); $splash.Controls.Add($lblSp2)
    $lblSp3 = New-Object System.Windows.Forms.Label; $lblSp3.Text = "ELSON (CRIATIVIDADE E TUDO) • $VersaoAtual"; $lblSp3.Font = New-Object System.Drawing.Font("Consolas", 8, [System.Drawing.FontStyle]::Bold); $lblSp3.ForeColor = $cMuted; $lblSp3.BackColor = [System.Drawing.Color]::Transparent; $lblSp3.TextAlign = "MiddleCenter"; $lblSp3.Size = New-Object System.Drawing.Size(460, 18); $lblSp3.Location = New-Object System.Drawing.Point(20, 240); $splash.Controls.Add($lblSp3)

    $spTimer = New-Object System.Windows.Forms.Timer; $spTimer.Interval = 22
    $spTimer.Add_Tick({
        $global:hxStep++
        if ($splash.Opacity -lt 1.0) { $splash.Opacity = [Math]::Min(1.0, $splash.Opacity + 0.14) }
        $splash.Invalidate()
        if ($global:hxStep -ge 42) { $spTimer.Stop(); $splash.Close() }
    })
    $splash.Add_Shown({ $spTimer.Start() })
    [void]$splash.ShowDialog()
    $spTimer.Dispose(); $splash.Dispose()

    # =================================================================
    # JANELA PRINCIPAL (1180 x 720) — LAYOUT 100% INVERTIDO
    # =================================================================
    $form = New-Object System.Windows.Forms.Form
    $form.Icon = [System.Drawing.SystemIcons]::Application
    $form.Text = "HELIX CORE // MODO 10 ORBITAL ($VersaoAtual)"
    $form.ClientSize = New-Object System.Drawing.Size(1180, 720)
    $form.StartPosition = "CenterScreen"
    $form.FormBorderStyle = "None"
    $form.BackColor = $cBg
    $form.ForeColor = $cText
    $form.Font = New-Object System.Drawing.Font("Segoe UI", 9.5)

    # =================================================================
    # ZONA A (ESQUERDA FULL-HEIGHT 0..388):
    # PROGRESSO NO TOPO-ESQUERDA + LOG VERTICAL FULL-HEIGHT (TOPO AO FIM)
    # =================================================================
    $leftWing = New-Object System.Windows.Forms.Panel
    $leftWing.Location = New-Object System.Drawing.Point(0, 0)
    $leftWing.Size = New-Object System.Drawing.Size(388, 720)
    $leftWing.BackColor = $cWing
    $leftWing.Add_Paint({
        $g = $_.Graphics
        $pSep = New-Object System.Drawing.Pen($cAmber, 1.5)
        $g.DrawLine($pSep, 387, 0, 387, 720)
        $pSep.Dispose()
    })
    $form.Controls.Add($leftWing)

    $lblLogHdr = New-Object System.Windows.Forms.Label
    $lblLogHdr.Text = "◈ BLACK-BOX // LOG VERTICAL"
    $lblLogHdr.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblLogHdr.ForeColor = $cAmber
    $lblLogHdr.AutoSize = $true
    $lblLogHdr.Location = New-Object System.Drawing.Point(12, 12)
    $leftWing.Controls.Add($lblLogHdr)

    $btnLogErr = New-Object System.Windows.Forms.Button
    $btnLogErr.Text = "ERROS"; $btnLogErr.Size = New-Object System.Drawing.Size(58, 22); $btnLogErr.Location = New-Object System.Drawing.Point(254, 9)
    $btnLogErr.FlatStyle = "Flat"; $btnLogErr.FlatAppearance.BorderSize = 1; $btnLogErr.FlatAppearance.BorderColor = $cBorder
    $btnLogErr.BackColor = $cPanel; $btnLogErr.ForeColor = $cCyan; $btnLogErr.Font = New-Object System.Drawing.Font("Consolas", 7.5, [System.Drawing.FontStyle]::Bold); $btnLogErr.Cursor = "Hand"
    $btnLogErr.Add_Click({ Open-TabelaDeErros })
    $leftWing.Controls.Add($btnLogErr)

    $btnLogClr = New-Object System.Windows.Forms.Button
    $btnLogClr.Text = "LIMPAR"; $btnLogClr.Size = New-Object System.Drawing.Size(58, 22); $btnLogClr.Location = New-Object System.Drawing.Point(316, 9)
    $btnLogClr.FlatStyle = "Flat"; $btnLogClr.FlatAppearance.BorderSize = 1; $btnLogClr.FlatAppearance.BorderColor = $cBorder
    $btnLogClr.BackColor = $cPanel; $btnLogClr.ForeColor = $cMuted; $btnLogClr.Font = New-Object System.Drawing.Font("Consolas", 7.5, [System.Drawing.FontStyle]::Bold); $btnLogClr.Cursor = "Hand"
    $btnLogClr.Add_Click({ $logBox.Clear(); Update-CustomScroll })
    $leftWing.Controls.Add($btnLogClr)

    # Status e Barra de Progresso no TOPO-ESQUERDA (antes do Log!)
    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = "Reator em standby. Selecione um módulo..."
    $lblStatus.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblStatus.ForeColor = $cCyan
    $lblStatus.Location = New-Object System.Drawing.Point(12, 38)
    $lblStatus.Size = New-Object System.Drawing.Size(362, 18)
    $leftWing.Controls.Add($lblStatus)

    $progressBarBg = New-Object System.Windows.Forms.Panel
    $progressBarBg.Location = New-Object System.Drawing.Point(12, 60)
    $progressBarBg.Size = New-Object System.Drawing.Size(362, 10)
    $progressBarBg.BackColor = $cPanel
    $leftWing.Controls.Add($progressBarBg)

    $progressBarFill = New-Object System.Windows.Forms.Panel
    $progressBarFill.Location = New-Object System.Drawing.Point(0, 0)
    $progressBarFill.Size = New-Object System.Drawing.Size(0, 10)
    $progressBarFill.BackColor = $cAmber
    $progressBarBg.Controls.Add($progressBarFill)

    $progressPulse = New-Object System.Windows.Forms.Panel
    $progressPulse.Location = New-Object System.Drawing.Point(-90, 0)
    $progressPulse.Size = New-Object System.Drawing.Size(90, 10)
    $progressPulse.BackColor = $cViolet
    $progressPulse.Visible = $false
    $progressBarBg.Controls.Add($progressPulse)
    $progressPulse.BringToFront()

    # Log Vertical ocupando toda a altura esquerda (Y=78 ate Y=708 -> 630px de altura!)
    $logContainer = New-Object System.Windows.Forms.Panel
    $logContainer.Location = New-Object System.Drawing.Point(12, 78)
    $logContainer.Size = New-Object System.Drawing.Size(362, 630)
    $logContainer.BackColor = $cPanel
    $logContainer.BorderStyle = "FixedSingle"
    $leftWing.Controls.Add($logContainer)

    $logBox = New-Object System.Windows.Forms.TextBox
    $logBox.Multiline = $true; $logBox.ReadOnly = $true; $logBox.WordWrap = $true; $logBox.ScrollBars = "None"
    $logBox.Location = New-Object System.Drawing.Point(8, 8)
    $logBox.Size = New-Object System.Drawing.Size(330, 612)
    $logBox.BackColor = $cPanel; $logBox.ForeColor = $cText
    $logBox.Font = New-Object System.Drawing.Font("Consolas", 8.8, [System.Drawing.FontStyle]::Bold)
    $logBox.BorderStyle = "None"
    $logContainer.Controls.Add($logBox)
    Initialize-LogErroClique

    $customScrollBg = New-Object System.Windows.Forms.Panel
    $customScrollBg.Location = New-Object System.Drawing.Point(344, 0)
    $customScrollBg.Size = New-Object System.Drawing.Size(16, 630)
    $customScrollBg.BackColor = $cWing; $customScrollBg.Cursor = "Hand"
    $logContainer.Controls.Add($customScrollBg)

    $customScrollThumb = New-Object System.Windows.Forms.Panel
    $customScrollThumb.Location = New-Object System.Drawing.Point(2, 2)
    $customScrollThumb.Size = New-Object System.Drawing.Size(12, 624)
    $customScrollThumb.BackColor = $cAmber; $customScrollThumb.Cursor = "Hand"
    $customScrollBg.Controls.Add($customScrollThumb)

    $global:scrollDragging = $false; $global:scrollDragOffsetY = 0
    $logBox.Add_MouseWheel({ param($s, $e) $dl = if ($e.Delta -gt 0) { -3 } else { 3 }; [void][WinAPI.Desktop]::SendMessage($logBox.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr]$dl); Update-CustomScroll })
    $logBox.Add_KeyUp({ Update-CustomScroll }); $logBox.Add_TextChanged({ Update-CustomScroll })
    $customScrollThumb.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { $global:scrollDragging = $true; $global:scrollDragOffsetY = $e.Y } })
    $customScrollThumb.Add_MouseMove({ if ($global:scrollDragging) { Set-LogScrollByThumbTop (($customScrollBg.PointToClient([System.Windows.Forms.Cursor]::Position)).Y - $global:scrollDragOffsetY) } })
    $customScrollThumb.Add_MouseUp({ $global:scrollDragging = $false })
    $customScrollBg.Add_MouseDown({ param($s, $e) if ($e.Button -eq "Left") { Set-LogScrollByThumbTop ($e.Y - [int]($customScrollThumb.Height / 2)) } })

    # =================================================================
    # ZONA B (TOPO-DIREITA 388..1180, Y=0..56):
    # CONTROLES DE JANELA + TIMERS + CHECKBOXES POS-CONCLUSAO NO TOPO!
    # =================================================================
    $global:mouseOffset = $null
    $topDock = New-Object System.Windows.Forms.Panel
    $topDock.Location = New-Object System.Drawing.Point(388, 0)
    $topDock.Size = New-Object System.Drawing.Size(792, 56)
    $topDock.BackColor = $cPanel
    $topDock.Add_Paint({
        $g = $_.Graphics
        $pB = New-Object System.Drawing.Pen($cBorder, 1)
        $g.DrawLine($pB, 0, 55, 792, 55)
        $pB.Dispose()
    })
    $form.Controls.Add($topDock)

    $topDock.Add_MouseDown({ if ($_.Button -eq "Left") { $global:mouseOffset = New-Object System.Drawing.Point($_.X, $_.Y) } })
    $topDock.Add_MouseMove({
        if ($_.Button -eq "Left" -and $global:mouseOffset) {
            $pos = [System.Windows.Forms.Control]::MousePosition
            $pos.Offset(-($global:mouseOffset.X + 388), -$global:mouseOffset.Y)
            $form.Location = $pos
        }
    })

    $lblDeckBrand = New-Object System.Windows.Forms.Label
    $lblDeckBrand.Text = "HELIX CORE // MODO 10"
    $lblDeckBrand.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblDeckBrand.ForeColor = $cAmber
    $lblDeckBrand.AutoSize = $true
    $lblDeckBrand.Location = New-Object System.Drawing.Point(14, 7)
    $topDock.Controls.Add($lblDeckBrand)

    $lblRuntimeHelix = New-Object System.Windows.Forms.Label
    $lblRuntimeHelix.Text = "Tempo: Tarefa 00m 00s | Total 00m 00s"
    $lblRuntimeHelix.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold)
    $lblRuntimeHelix.ForeColor = $cCyan
    $lblRuntimeHelix.AutoSize = $true
    $lblRuntimeHelix.Location = New-Object System.Drawing.Point(215, 8)
    $topDock.Controls.Add($lblRuntimeHelix)

    # Checkboxes movidos do Rodape para o TOPO-DIREITA
    $chkReiniciar = New-Object System.Windows.Forms.CheckBox; $chkReiniciar.Text = "Reiniciar"; $chkReiniciar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkReiniciar.AutoSize = $true; $chkReiniciar.Location = New-Object System.Drawing.Point(14, 30); $chkReiniciar.ForeColor = $cAmber; $chkReiniciar.Cursor = "Hand"; $chkReiniciar.Add_CheckedChanged({ if ($chkReiniciar.Checked) { $chkSair.Checked = $false; $chkDesligar.Checked = $false } }); $topDock.Controls.Add($chkReiniciar)
    $chkDesligar = New-Object System.Windows.Forms.CheckBox; $chkDesligar.Text = "Desligar"; $chkDesligar.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkDesligar.AutoSize = $true; $chkDesligar.Location = New-Object System.Drawing.Point(104, 30); $chkDesligar.ForeColor = $cErr; $chkDesligar.Cursor = "Hand"; $chkDesligar.Add_CheckedChanged({ if ($chkDesligar.Checked) { $chkSair.Checked = $false; $chkReiniciar.Checked = $false } }); $topDock.Controls.Add($chkDesligar)
    $chkSair = New-Object System.Windows.Forms.CheckBox; $chkSair.Text = "Sair ao fim"; $chkSair.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkSair.AutoSize = $true; $chkSair.Location = New-Object System.Drawing.Point(190, 30); $chkSair.ForeColor = $cText; $chkSair.Cursor = "Hand"; $chkSair.Add_CheckedChanged({ if ($chkSair.Checked) { $chkReiniciar.Checked = $false; $chkDesligar.Checked = $false } }); $topDock.Controls.Add($chkSair)
    $chkRelatorio = New-Object System.Windows.Forms.CheckBox; $chkRelatorio.Text = "Relatório HTML"; $chkRelatorio.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkRelatorio.AutoSize = $true; $chkRelatorio.Location = New-Object System.Drawing.Point(290, 30); $chkRelatorio.ForeColor = $cCyan; $chkRelatorio.Cursor = "Hand"; $topDock.Controls.Add($chkRelatorio)
    $chkTeste = New-Object System.Windows.Forms.CheckBox; $chkTeste.Text = "Modo Teste"; $chkTeste.Font = New-Object System.Drawing.Font("Segoe UI", 8.5, [System.Drawing.FontStyle]::Bold); $chkTeste.AutoSize = $true; $chkTeste.Location = New-Object System.Drawing.Point(416, 30); $chkTeste.ForeColor = $cViolet; $chkTeste.Cursor = "Hand"; $topDock.Controls.Add($chkTeste)

    $btnMin = New-Object System.Windows.Forms.Button; $btnMin.Text = "—"; $btnMin.Size = New-Object System.Drawing.Size(42, 34); $btnMin.Location = New-Object System.Drawing.Point(706, 0); $btnMin.FlatStyle = "Flat"; $btnMin.FlatAppearance.BorderSize = 0; $btnMin.BackColor = $cPanel; $btnMin.ForeColor = $cText; $btnMin.Cursor = "Hand"; $btnMin.Add_Click({ $form.WindowState = "Minimized" }); $topDock.Controls.Add($btnMin)
    $btnClose = New-Object System.Windows.Forms.Button; $btnClose.Text = "✕"; $btnClose.Size = New-Object System.Drawing.Size(44, 34); $btnClose.Location = New-Object System.Drawing.Point(748, 0); $btnClose.FlatStyle = "Flat"; $btnClose.FlatAppearance.BorderSize = 0; $btnClose.BackColor = $cPanel; $btnClose.ForeColor = $cText; $btnClose.Cursor = "Hand"; $btnClose.Add_MouseEnter({ $this.BackColor = $cErr }); $btnClose.Add_MouseLeave({ $this.BackColor = $cPanel }); $btnClose.Add_Click({ $form.Close() }); $topDock.Controls.Add($btnClose)

    # =================================================================
    # ZONA C (CENTRO-DIREITA 388..1180, Y=56..636):
    # REATOR ORBITAL GDI+ (ESQUERDA DO DECK) + PODS ESCALONADOS (DIREITA DO DECK)
    # =================================================================
    $arena = New-Object System.Windows.Forms.Panel
    $arena.Location = New-Object System.Drawing.Point(388, 56)
    $arena.Size = New-Object System.Drawing.Size(792, 580)
    $arena.BackColor = $cBg
    $form.Controls.Add($arena)

    $global:helixRotor = 0
    $global:helixSector = "TUDO"

    $orbitalBox = New-Object System.Windows.Forms.Panel
    $orbitalBox.Location = New-Object System.Drawing.Point(8, 8)
    $orbitalBox.Size = New-Object System.Drawing.Size(346, 564)
    $orbitalBox.BackColor = $cWing
    $orbitalBox.Add_Paint({
        $g = $_.Graphics
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $rot = $global:helixRotor
        $cx = 152; $cy = 282

        # Outer Orbital Arc & Gyroscope Rings
        $pGrid = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(30, 168, 85, 247), 1)
        $g.DrawEllipse($pGrid, ($cx - 140), ($cy - 140), 280, 280)
        $g.DrawEllipse($pGrid, ($cx - 102), ($cy - 102), 204, 204)
        $g.DrawLine($pGrid, $cx, 35, $cx, 530)
        $g.DrawLine($pGrid, 14, $cy, 332, $cy)

        $pArc1 = New-Object System.Drawing.Pen($cAmber, 2.5)
        $pArc2 = New-Object System.Drawing.Pen($cViolet, 2.5)
        $pArc3 = New-Object System.Drawing.Pen($cCyan, 2.0)

        $g.DrawArc($pArc1, ($cx - 122), ($cy - 122), 244, 244, $rot, 135)
        $g.DrawArc($pArc1, ($cx - 122), ($cy - 122), 244, 244, ($rot + 180), 135)
        $g.DrawArc($pArc2, ($cx - 88), ($cy - 88), 176, 176, (360 - ($rot * 2)), 240)
        $g.DrawArc($pArc3, ($cx - 66), ($cy - 66), 132, 132, ($rot * 3), 200)

        # Connector beams from Reactor Core to the 5 Orbital Satellites
        $pBeam = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(85, 255, 176, 32), 1.3)
        foreach ($sy in @(78, 178, 282, 386, 486)) {
            $g.DrawLine($pBeam, $cx, $cy, 224, $sy)
        }

        $pBorder = New-Object System.Drawing.Pen($cBorder, 1)
        $g.DrawRectangle($pBorder, 0, 0, 345, 563)

        $pGrid.Dispose(); $pArc1.Dispose(); $pArc2.Dispose(); $pArc3.Dispose(); $pBeam.Dispose(); $pBorder.Dispose()
    })
    $arena.Controls.Add($orbitalBox)

    $lblOrbTitle = New-Object System.Windows.Forms.Label
    $lblOrbTitle.Text = "SELETOR ORBITAL DE SETOR"
    $lblOrbTitle.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold)
    $lblOrbTitle.ForeColor = $cViolet
    $lblOrbTitle.BackColor = [System.Drawing.Color]::Transparent
    $lblOrbTitle.AutoSize = $true
    $lblOrbTitle.Location = New-Object System.Drawing.Point(14, 12)
    $orbitalBox.Controls.Add($lblOrbTitle)

    # Central Core Quick-Ignition Button inside the Orbital Gyroscope
    $btnReactorCore = New-Object System.Windows.Forms.Button
    $btnReactorCore.Text = "IGNIÇÃO`r`nTUDO+OFF"
    $btnReactorCore.Size = New-Object System.Drawing.Size(96, 96)
    $btnReactorCore.Location = New-Object System.Drawing.Point(104, 234)
    $btnReactorCore.FlatStyle = "Flat"; $btnReactorCore.FlatAppearance.BorderSize = 2; $btnReactorCore.FlatAppearance.BorderColor = $cAmber
    $btnReactorCore.BackColor = $cPod; $btnReactorCore.ForeColor = $cAmber
    $btnReactorCore.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold)
    $btnReactorCore.Cursor = "Hand"
    $btnReactorCore.Add_MouseEnter({ $this.BackColor = $cAmber; $this.ForeColor = $cWing })
    $btnReactorCore.Add_MouseLeave({ $this.BackColor = $cPod; $this.ForeColor = $cAmber })
    $btnReactorCore.Add_Click({
        Start-Task "TUDO com Office" (Lote @(
            (Passo 1 5 "Chrome" (W "Google.Chrome")),
            (Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 5 5 "Office" "Install-OfficeDeployment")
        )) -total 5
    })
    $orbitalBox.Controls.Add($btnReactorCore)

    # 5 Orbital Satellite Nodes arranged along a curved arc on the right edge of the Gyroscope
    $satViews = @{}
    $satBtns  = @{}
    function Set-HelixSector([string]$Sec) {
        $global:helixSector = $Sec
        $global:helixRotor = ($global:helixRotor + 48) % 360
        $orbitalBox.Invalidate()
        foreach ($k in $satViews.Keys) {
            $active = ($k -eq $Sec)
            $satViews[$k].Visible = $active
            if ($active) {
                $satBtns[$k].BackColor = $cAmber
                $satBtns[$k].ForeColor = $cWing
            } else {
                $satBtns[$k].BackColor = $cPod
                $satBtns[$k].ForeColor = $cText
            }
        }
    }

    $satSpecs = @(
        @{ Key = "TUDO";    Label = "01 ● PACOTES";  X = 186; Y = 58 },
        @{ Key = "APPS";    Label = "02 ● PROGRAMAS"; X = 212; Y = 158 },
        @{ Key = "GAMER";   Label = "03 ● KIT GAMER"; X = 222; Y = 262 },
        @{ Key = "LOJAS";   Label = "04 ● LOJAS";     X = 212; Y = 366 },
        @{ Key = "SISTEMA"; Label = "05 ● SISTEMA";   X = 186; Y = 466 }
    )

    foreach ($sp in $satSpecs) {
        $sb = New-Object System.Windows.Forms.Button
        $sb.Text = $sp.Label
        $sb.Location = New-Object System.Drawing.Point($sp.X, $sp.Y)
        $sb.Size = New-Object System.Drawing.Size(116, 40)
        $sb.FlatStyle = "Flat"; $sb.FlatAppearance.BorderSize = 1; $sb.FlatAppearance.BorderColor = $cAmber
        $sb.Font = New-Object System.Drawing.Font("Consolas", 8.2, [System.Drawing.FontStyle]::Bold)
        $sb.Cursor = "Hand"
        $sb.Tag = $sp.Key
        $sb.Add_Click({ Set-HelixSector $this.Tag })
        $orbitalBox.Controls.Add($sb)
        $satBtns[$sp.Key] = $sb

        $sv = New-Object System.Windows.Forms.Panel
        $sv.Location = New-Object System.Drawing.Point(362, 8)
        $sv.Size = New-Object System.Drawing.Size(422, 564)
        $sv.BackColor = $cBg
        $sv.Visible = $false
        $arena.Controls.Add($sv)
        $satViews[$sp.Key] = $sv
    }

    # Helper: Staggered Diagonal / Chamfered Action Pods (Right-aligned index badge + alternating X indent!)
    function Add-StaggeredPod {
        param($Parent, [int]$Index, [int]$Y, [int]$H, [string]$Title, [string]$Desc, [System.Drawing.Color]$GlowCol, [scriptblock]$Action)
        $indent = if (($Index % 2) -eq 1) { 4 } else { 28 }
        $w = 414 - $indent
        $pod = New-Object System.Windows.Forms.Panel
        $pod.Location = New-Object System.Drawing.Point($indent, $Y)
        $pod.Size = New-Object System.Drawing.Size($w, $H)
        $pod.BackColor = $cPod
        $pod.Cursor = "Hand"
        $pod.Tag = @{ Action = $Action; Glow = $GlowCol; Num = ("{0:D2}" -f $Index) }

        $pod.Add_Paint({
            $g = $_.Graphics
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $rect = New-Object System.Drawing.Rectangle(0, 0, ($this.Width - 1), ($this.Height - 1))
            $path = [HelixGfx]::ChamferRect($rect, 10)
            $pen = New-Object System.Drawing.Pen($this.Tag.Glow, 1.5)
            $g.DrawPath($pen, $path)
            $pen.Dispose(); $path.Dispose()

            # Right-side telemetry badge (inverted side!)
            $brTag = New-Object System.Drawing.SolidBrush($this.Tag.Glow)
            $g.FillRectangle($brTag, ($this.Width - 40), 0, 40, $this.Height)
            $fNum = New-Object System.Drawing.Font("Consolas", 11, [System.Drawing.FontStyle]::Bold)
            $brDark = New-Object System.Drawing.SolidBrush($cWing)
            $g.DrawString($this.Tag.Num, $fNum, $brDark, ($this.Width - 31), [int](($this.Height - 18) / 2))
            $brTag.Dispose(); $fNum.Dispose(); $brDark.Dispose()
        })

        $lblT = New-Object System.Windows.Forms.Label
        $lblT.Text = $Title
        $lblT.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
        $lblT.ForeColor = $cText
        $lblT.BackColor = [System.Drawing.Color]::Transparent
        $lblT.Location = New-Object System.Drawing.Point(14, 10)
        $lblT.Size = New-Object System.Drawing.Size(($w - 60), 20)
        $lblT.Cursor = "Hand"
        $pod.Controls.Add($lblT)

        $lblD = New-Object System.Windows.Forms.Label
        $lblD.Text = $Desc
        $lblD.Font = New-Object System.Drawing.Font("Segoe UI", 8.2)
        $lblD.ForeColor = $cMuted
        $lblD.BackColor = [System.Drawing.Color]::Transparent
        $lblD.Location = New-Object System.Drawing.Point(14, 32)
        $lblD.Size = New-Object System.Drawing.Size(($w - 60), ($H - 38))
        $lblD.Cursor = "Hand"
        $pod.Controls.Add($lblD)

        $pod.Add_MouseEnter({ $this.BackColor = $cPodHov })
        $pod.Add_MouseLeave({ if (-not $this.ClientRectangle.Contains($this.PointToClient([System.Windows.Forms.Cursor]::Position))) { $this.BackColor = $cPod } })
        $pod.Add_Click({ try { & $this.Tag.Action } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        foreach ($sub in @($lblT, $lblD)) {
            $sub.Add_MouseEnter({ $this.Parent.BackColor = $cPodHov })
            $sub.Add_MouseLeave({ $p = $this.Parent; if (-not $p.ClientRectangle.Contains($p.PointToClient([System.Windows.Forms.Cursor]::Position))) { $p.BackColor = $cPod } })
            $sub.Add_Click({ try { & $this.Parent.Tag.Action } catch { [System.Windows.Forms.MessageBox]::Show("Erro: $_") } })
        }
        $Parent.Controls.Add($pod)
    }

    # --- SETOR 01: PACOTES EM LOTE ---
    $sv1 = $satViews["TUDO"]
    Add-StaggeredPod -Parent $sv1 -Index 1 -Y 8   -H 124 -Title "INSTALAR TUDO + OFFICE 365 (5x)" -Desc "Chrome • Acrobat Reader • WinRAR • MSI Afterburner • Office 365 + Atalhos no Desktop" -GlowCol $cAmber -Action {
        Start-Task "TUDO com Office" (Lote @(
            (Passo 1 5 "Chrome" (W "Google.Chrome")),
            (Passo 2 5 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 5 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 5 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 5 5 "Office" "Install-OfficeDeployment")
        )) -total 5
    }
    Add-StaggeredPod -Parent $sv1 -Index 2 -Y 148 -H 124 -Title "INSTALAR TUDO SEM MSI (4x)" -Desc "Chrome • Acrobat Reader • WinRAR • Office 365 + Atalhos (Ideal para notebooks e escritórios)" -GlowCol $cOk -Action {
        Start-Task "INSTALAR TUDO (Sem MSI)" (Lote @(
            (Passo 1 4 "Chrome" (W "Google.Chrome")),
            (Passo 2 4 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 4 "WinRAR" (W "RARLab.WinRAR")),
            (Passo 4 4 "Office" "Install-OfficeDeployment")
        )) -total 4
    }
    Add-StaggeredPod -Parent $sv1 -Index 3 -Y 288 -H 124 -Title "PACOTE ESSENCIAL LEVE (3x)" -Desc "Chrome • Acrobat Reader • WinRAR (Sem MSI Afterburner e sem pacote Office)" -GlowCol $cCyan -Action {
        Start-Task "TUDO Sem MSI e sem Office" (Lote @(
            (Passo 1 3 "Chrome" (W "Google.Chrome")),
            (Passo 2 3 "Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit")),
            (Passo 3 3 "WinRAR" (W "RARLab.WinRAR"))
        )) -total 3
    }
    Add-StaggeredPod -Parent $sv1 -Index 4 -Y 428 -H 124 -Title "KIT GAMER COMPLETO (8x)" -Desc "Desempenho Máximo • Afterburner • .NET 8/10 • VC++ • DirectX • App GPU • .NET 3.5" -GlowCol $cViolet -Action {
        Start-Task "Kit Gamer" (Lote @(
            (Passo 1 8 "Desempenho Maximo" "Install-GamerPowerPlan"),
            (Passo 2 8 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 3 8 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'"),
            (Passo 4 8 ".NET Desktop Runtime 10" "Invoke-EtapaIsolada 'Install-GamerDotNet10'"),
            (Passo 5 8 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'"),
            (Passo 6 8 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'"),
            (Passo 7 8 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'"),
            (Passo 8 8 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")
        )) -total 8
    }

    # --- SETOR 02: PROGRAMAS INDIVIDUAIS ---
    $sv2 = $satViews["APPS"]
    Add-StaggeredPod -Parent $sv2 -Index 1 -Y 6   -H 72 -Title "GOOGLE CHROME" -Desc "Navegador + Fixação automática na Barra de Tarefas" -GlowCol $cAmber -Action { Start-Task "Chrome" (Lote @(Passo 1 1 "Chrome" (W "Google.Chrome"))) }
    Add-StaggeredPod -Parent $sv2 -Index 2 -Y 86  -H 72 -Title "WINRAR + REGISTRO" -Desc "Compactador 64-bit com ativação automática" -GlowCol $cCyan -Action { Start-Task "WinRAR" (Lote @(Passo 1 1 "WinRAR" (W "RARLab.WinRAR"))) }
    Add-StaggeredPod -Parent $sv2 -Index 3 -Y 166 -H 72 -Title "MSI AFTERBURNER" -Desc "Telemetria e curva de ventoinha da GPU" -GlowCol $cViolet -Action { Start-Task "Afterburner" (Lote @(Passo 1 1 "MSI Afterburner" (W "Guru3D.Afterburner"))) }
    Add-StaggeredPod -Parent $sv2 -Index 4 -Y 246 -H 72 -Title "ADOBE ACROBAT READER" -Desc "Leitor oficial de documentos PDF 64-bit" -GlowCol $cErr -Action { Start-Task "Adobe Reader" (Lote @(Passo 1 1 "Adobe Acrobat Reader" (W "Adobe.Acrobat.Reader.64-bit"))) }
    Add-StaggeredPod -Parent $sv2 -Index 5 -Y 326 -H 72 -Title "SUMATRA PDF (LEVE)" -Desc "Leitor ultrarrápido alternativo ao Adobe Reader" -GlowCol $cOk -Action { Start-Task "SumatraPDF" (Lote @(Passo 1 1 "SumatraPDF" (W "SumatraPDF.SumatraPDF"))) }
    Add-StaggeredPod -Parent $sv2 -Index 6 -Y 406 -H 72 -Title "MICROSOFT OFFICE 365" -Desc "Implantação automatizada + Atalhos no Desktop" -GlowCol $cAmber -Action { Start-Task "Office e atalhos" (Lote @(Passo 1 1 "Office" "Install-OfficeDeployment")) }
    Add-StaggeredPod -Parent $sv2 -Index 7 -Y 486 -H 70 -Title "CRIAR ATALHOS DO OFFICE" -Desc "Gera a pasta de atalhos na Área de Trabalho" -GlowCol $cCyan -Action { Start-Task "Atalhos do Office" (Lote @(Passo 1 1 "Atalhos Office" "Copy-OfficeShortcuts")) }

    # --- SETOR 03: KIT GAMER ---
    $sv3 = $satViews["GAMER"]
    Add-StaggeredPod -Parent $sv3 -Index 1 -Y 8   -H 84 -Title "DESEMPENHO MÁXIMO" -Desc "Desbloqueia e ativa o plano oculto de energia extrema" -GlowCol $cAmber -Action { Start-Task "Desempenho Maximo" (Lote @(Passo 1 1 "Desempenho Maximo" "Install-GamerPowerPlan")) }
    Add-StaggeredPod -Parent $sv3 -Index 2 -Y 100 -H 84 -Title "VISUAL C++ REDIST. AIO" -Desc "Pacotes x64 e x86 (2015-2022) para jogos modernos" -GlowCol $cViolet -Action { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Invoke-EtapaIsolada 'Install-GamerVCRedist'")) }
    Add-StaggeredPod -Parent $sv3 -Index 3 -Y 192 -H 84 -Title "DIRECTX RUNTIMES" -Desc "Bibliotecas gráficas DirectX completas" -GlowCol $cOk -Action { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Invoke-EtapaIsolada 'Install-GamerDirectX'")) }
    Add-StaggeredPod -Parent $sv3 -Index 4 -Y 284 -H 84 -Title ".NET DESKTOP RUNTIME 8" -Desc "Runtime atual para aplicativos e ferramentas Windows" -GlowCol $cCyan -Action { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Invoke-EtapaIsolada 'Install-GamerDotNet8'")) }
    Add-StaggeredPod -Parent $sv3 -Index 5 -Y 376 -H 84 -Title ".NET FRAMEWORK 3.5" -Desc "Habilitação via DISM / Windows Update / Mídia" -GlowCol $cAmber -Action { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Invoke-EtapaIsolada 'Install-GamerNetFx3'")) }
    Add-StaggeredPod -Parent $sv3 -Index 6 -Y 468 -H 84 -Title "APP OFICIAL DA GPU" -Desc "Detecção automática NVIDIA, AMD Radeon ou Intel Arc" -GlowCol $cViolet -Action { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Invoke-EtapaIsolada 'Install-GamerGPUApp'")) }

    # --- SETOR 04: LOJAS DE JOGOS ---
    $sv4 = $satViews["LOJAS"]
    $hxStores = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet"; "Discord" = "Discord.Discord"; "App Xbox" = "Xbox.App" }
    $hxStoreChks = @()
    $si = 0
    foreach ($sn in $hxStores.Keys) {
        $si++
        $indS = if (($si % 2) -eq 1) { 8 } else { 32 }
        $chkS = New-Object System.Windows.Forms.CheckBox
        $chkS.Text = "  [0$si]  $sn"
        $chkS.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold)
        $chkS.ForeColor = $cText; $chkS.BackColor = $cPod
        $chkS.Padding = New-Object System.Windows.Forms.Padding(16, 0, 0, 0)
        $chkS.Location = New-Object System.Drawing.Point($indS, (12 + (($si - 1) * 70)))
        $chkS.Size = New-Object System.Drawing.Size((406 - $indS), 58)
        $chkS.Tag = $hxStores[$sn]; $chkS.Cursor = "Hand"
        $hxStoreChks += $chkS
        $sv4.Controls.Add($chkS)
    }
    $chkHxAllSt = New-Object System.Windows.Forms.CheckBox; $chkHxAllSt.Text = "Selecionar Todas"; $chkHxAllSt.Font = New-Object System.Drawing.Font("Consolas", 9, [System.Drawing.FontStyle]::Bold); $chkHxAllSt.ForeColor = $cCyan; $chkHxAllSt.AutoSize = $true; $chkHxAllSt.Location = New-Object System.Drawing.Point(12, 446); $chkHxAllSt.Cursor = "Hand"; $chkHxAllSt.Add_CheckedChanged({ foreach ($c in $hxStoreChks) { $c.Checked = $this.Checked } }); $sv4.Controls.Add($chkHxAllSt)
    $btnHxInstSt = New-Object System.Windows.Forms.Button; $btnHxInstSt.Text = "INJETAR LOJAS SELECIONADAS"; $btnHxInstSt.Size = New-Object System.Drawing.Size(404, 54); $btnHxInstSt.Location = New-Object System.Drawing.Point(10, 486); $btnHxInstSt.FlatStyle = "Flat"; $btnHxInstSt.FlatAppearance.BorderSize = 0; $btnHxInstSt.BackColor = $cAmber; $btnHxInstSt.ForeColor = $cWing; $btnHxInstSt.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $btnHxInstSt.Cursor = "Hand"
    $btnHxInstSt.Add_Click({
        $sel = @($hxStoreChks | Where-Object { $_.Checked })
        if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhuma loja selecionada!"); return }
        $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text.Substring(7).Trim())" (W "$($c.Tag)") }
        Start-Task "Launchers ($($sel.Count) lojas)" (Lote $passos) -total $sel.Count
    })
    $sv4.Controls.Add($btnHxInstSt)

    # --- SETOR 05: SISTEMA, DRIVERS & PERSONALIZADA ---
    $sv5 = $satViews["SISTEMA"]
    Add-StaggeredPod -Parent $sv5 -Index 1 -Y 8   -H 98 -Title "WINDOWS UPDATE" -Desc "Verifica, baixa e aplica atualizações acumulativas do Windows" -GlowCol $cCyan -Action { Start-Task "Atualizar Windows" (Lote @(Passo 1 1 "Windows Update" "Invoke-WindowsUpdate")) }
    Add-StaggeredPod -Parent $sv5 -Index 2 -Y 118 -H 98 -Title "DRIVERS UPDATE" -Desc "Busca e instala drivers via catálogo Windows Update" -GlowCol $cViolet -Action { Start-Task "Atualizar Drivers" (Lote @(Passo 1 1 "Drivers Update" "Invoke-DriverUpdate")) }
    Add-StaggeredPod -Parent $sv5 -Index 3 -Y 228 -H 98 -Title "BACKUP DE DRIVERS" -Desc "Exporta todos os drivers instalados antes de formatar" -GlowCol $cOk -Action { Start-DriversBackup }
    Add-StaggeredPod -Parent $sv5 -Index 4 -Y 338 -H 98 -Title "RESTAURAR DRIVERS" -Desc "Reinstala drivers a partir da pasta de backup salva" -GlowCol $cAmber -Action { Start-DriversRestore }
    Add-StaggeredPod -Parent $sv5 -Index 5 -Y 448 -H 104 -Title "INSTALAÇÃO PERSONALIZADA (21x)" -Desc "Abre a matriz completa de 21 módulos para seleção sob medida" -GlowCol $cErr -Action {
        $modalH = New-Object System.Windows.Forms.Form; $modalH.ClientSize = New-Object System.Drawing.Size(470, 540); $modalH.StartPosition = "CenterParent"; $modalH.FormBorderStyle = "None"; $modalH.BackColor = $cWing; $modalH.ForeColor = $cText
        $btnCMH = New-Object System.Windows.Forms.Button; $btnCMH.Text = "✕"; $btnCMH.Size = New-Object System.Drawing.Size(42, 32); $btnCMH.Location = New-Object System.Drawing.Point(428, 0); $btnCMH.FlatStyle = "Flat"; $btnCMH.FlatAppearance.BorderSize = 0; $btnCMH.ForeColor = $cText; $btnCMH.Add_Click({ $modalH.Close() }); $modalH.Controls.Add($btnCMH)
        $lblMTH = New-Object System.Windows.Forms.Label; $lblMTH.Text = "MATRIZ PERSONALIZADA HELIX (21x):"; $lblMTH.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold); $lblMTH.ForeColor = $cAmber; $lblMTH.AutoSize = $true; $lblMTH.Location = New-Object System.Drawing.Point(18, 14); $modalH.Controls.Add($lblMTH)
        $allItems = [ordered]@{
            "Google Chrome" = (W "Google.Chrome"); "WinRAR" = (W "RARLab.WinRAR"); "MSI Afterburner" = (W "Guru3D.Afterburner")
            "Adobe Acrobat Reader" = (W "Adobe.Acrobat.Reader.64-bit"); "SumatraPDF (alt. Adobe)" = (W "SumatraPDF.SumatraPDF"); "Microsoft Office" = "Install-OfficeDeployment"; "Atalhos do Office" = "Copy-OfficeShortcuts"
            "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Invoke-EtapaIsolada 'Install-GamerNetFx3'"
            ".NET Desktop Runtime 8" = "Invoke-EtapaIsolada 'Install-GamerDotNet8'"; "Visual C++ Redist." = "Invoke-EtapaIsolada 'Install-GamerVCRedist'"
            "DirectX Runtimes" = "Invoke-EtapaIsolada 'Install-GamerDirectX'"; "App Oficial da GPU" = "Invoke-EtapaIsolada 'Install-GamerGPUApp'"
            "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
            "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet"); "Discord" = (W "Discord.Discord"); "App Xbox" = (W "Xbox.App")
            "Atualizar Windows" = "Invoke-WindowsUpdate"; "Atualizar Drivers" = "Invoke-DriverUpdate"
        }
        $chkListH = @(); $idxH = 0
        foreach ($in in $allItems.Keys) {
            $idxH++; $colI = ($idxH - 1) % 2; $rowI = [Math]::Floor(($idxH - 1) / 2)
            $chkH = New-Object System.Windows.Forms.CheckBox; $chkH.Text = $in; $chkH.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkH.ForeColor = $cText; $chkH.Size = New-Object System.Drawing.Size(205, 28); $chkH.Location = New-Object System.Drawing.Point((22 + ($colI * 220)), (52 + ($rowI * 36))); $chkH.Tag = $allItems[$in]
            $chkListH += $chkH; $modalH.Controls.Add($chkH)
        }
        $chkAllH = New-Object System.Windows.Forms.CheckBox; $chkAllH.Text = "Marcar / Desmarcar Todos"; $chkAllH.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold); $chkAllH.AutoSize = $true; $chkAllH.Location = New-Object System.Drawing.Point(255, 444); $chkAllH.ForeColor = $cCyan; $chkAllH.Add_CheckedChanged({ foreach ($c in $chkListH) { $c.Checked = $this.Checked } }); $modalH.Controls.Add($chkAllH)
        $btnOkH = New-Object System.Windows.Forms.Button; $btnOkH.Text = "EXECUTAR MATRIZ"; $btnOkH.Size = New-Object System.Drawing.Size(420, 44); $btnOkH.Location = New-Object System.Drawing.Point(25, 478); $btnOkH.FlatStyle = "Flat"; $btnOkH.FlatAppearance.BorderSize = 0; $btnOkH.BackColor = $cAmber; $btnOkH.ForeColor = $cWing; $btnOkH.Font = New-Object System.Drawing.Font("Consolas", 10, [System.Drawing.FontStyle]::Bold)
        $btnOkH.Add_Click({
            $sel = @($chkListH | Where-Object { $_.Checked })
            if ($sel.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show("Nenhum item selecionado!"); return }
            $passos = @(); $i = 0; foreach ($c in $sel) { $i++; $passos += Passo $i $sel.Count "$($c.Text)" $c.Tag }
            $modalH.Close(); Start-Task "Personalizada ($($sel.Count) itens)" (Lote $passos) -total $sel.Count
        })
        $modalH.Controls.Add($btnOkH); [void]$modalH.ShowDialog($form); $modalH.Dispose()
    }

    Set-HelixSector "TUDO"

    # =================================================================
    # ZONA D (BASE-DIREITA 388..1180, Y=636..720):
    # TELEMETRIA DE HARDWARE/REDE + CHAVES INSTANTANEAS & SAIR
    # =================================================================
    $botDock = New-Object System.Windows.Forms.Panel
    $botDock.Location = New-Object System.Drawing.Point(388, 636)
    $botDock.Size = New-Object System.Drawing.Size(792, 84)
    $botDock.BackColor = $cPanel
    $botDock.Add_Paint({
        $g = $_.Graphics
        $pT = New-Object System.Drawing.Pen($cBorder, 1)
        $g.DrawLine($pT, 0, 0, 792, 0)
        $pT.Dispose()
    })
    $form.Controls.Add($botDock)

    $lblHxOs = New-Object System.Windows.Forms.Label
    $lblHxOs.Text = "$WinNome (Build $WinBuild) • ELSON (CRIATIVIDADE E TUDO)"
    $lblHxOs.Font = New-Object System.Drawing.Font("Consolas", 8.2, [System.Drawing.FontStyle]::Bold)
    $lblHxOs.ForeColor = $cMuted
    $lblHxOs.AutoSize = $true
    $lblHxOs.Location = New-Object System.Drawing.Point(14, 14)
    $botDock.Controls.Add($lblHxOs)

    $lblHxNet = New-Object System.Windows.Forms.Label
    $lblHxNet.Text = "Verificando link de rede..."
    $lblHxNet.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold)
    $lblHxNet.ForeColor = $cOk
    $lblHxNet.AutoSize = $true
    $lblHxNet.Location = New-Object System.Drawing.Point(14, 42)
    $botDock.Controls.Add($lblHxNet)

    function Update-HelixNet {
        try {
            $nics = [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() | Where-Object {
                $_.OperationalStatus -eq [System.Net.NetworkInformation.OperationalStatus]::Up -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Loopback -and
                $_.NetworkInterfaceType -ne [System.Net.NetworkInformation.NetworkInterfaceType]::Tunnel -and
                $_.Description -notmatch '(?i)Virtual|Hyper-V|VMware|VirtualBox|TAP-|VPN|Pseudo|Bluetooth'
            }
            $eth = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Ethernet } | Select-Object -First 1
            $wifi = $nics | Where-Object { $_.NetworkInterfaceType -eq [System.Net.NetworkInformation.NetworkInterfaceType]::Wireless80211 } | Select-Object -First 1
            if ($eth) {
                $mbps = [Math]::Round($eth.Speed / 1000000)
                $spd = if ($mbps -ge 1000) { "$([Math]::Round($mbps / 1000, 1)) Gbps" } elseif ($mbps -gt 0) { "$mbps Mbps" } else { "Ativo" }
                $lblHxNet.Text = "● ETHERNET CONECTADO ($spd)"
                $lblHxNet.ForeColor = $cOk
            } elseif ($wifi) {
                $lblHxNet.Text = "▲ WI-FI ATIVO (PREFIRA CABO)"
                $lblHxNet.ForeColor = $cAmber
            } else {
                $lblHxNet.Text = "✕ SEM CONEXÃO DE REDE"
                $lblHxNet.ForeColor = $cErr
            }
        } catch { $lblHxNet.Text = "Rede indisponível" }
    }
    Update-HelixNet

    # 4 Instant Keys on Bottom-Right
    $btnWinAt = New-Object System.Windows.Forms.Button; $btnWinAt.Text = "WINDOWS AT"; $btnWinAt.Size = New-Object System.Drawing.Size(112, 46); $btnWinAt.Location = New-Object System.Drawing.Point(344, 19); $btnWinAt.FlatStyle = "Flat"; $btnWinAt.FlatAppearance.BorderSize = 1; $btnWinAt.FlatAppearance.BorderColor = $cAmber; $btnWinAt.BackColor = $cPod; $btnWinAt.ForeColor = $cAmber; $btnWinAt.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $btnWinAt.Cursor = "Hand"
    $btnWinAt.Add_Click({ Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) `"" -WindowStyle Minimized -PassThru })
    $botDock.Controls.Add($btnWinAt)

    $btnOffAt = New-Object System.Windows.Forms.Button; $btnOffAt.Text = "OFFICE AT"; $btnOffAt.Size = New-Object System.Drawing.Size(106, 46); $btnOffAt.Location = New-Object System.Drawing.Point(464, 19); $btnOffAt.FlatStyle = "Flat"; $btnOffAt.FlatAppearance.BorderSize = 1; $btnOffAt.FlatAppearance.BorderColor = $cViolet; $btnOffAt.BackColor = $cPod; $btnOffAt.ForeColor = $cViolet; $btnOffAt.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $btnOffAt.Cursor = "Hand"
    $btnOffAt.Add_Click({ Start-Process powershell -ArgumentList "-NoProfile -Command `"& ([ScriptBlock]::Create((irm https://get.activated.win))) /Ohook`"" -WindowStyle Minimized -PassThru })
    $botDock.Controls.Add($btnOffAt)

    $btnGoCustom = New-Object System.Windows.Forms.Button; $btnGoCustom.Text = "CUSTOM 21x"; $btnGoCustom.Size = New-Object System.Drawing.Size(106, 46); $btnGoCustom.Location = New-Object System.Drawing.Point(578, 19); $btnGoCustom.FlatStyle = "Flat"; $btnGoCustom.FlatAppearance.BorderSize = 1; $btnGoCustom.FlatAppearance.BorderColor = $cCyan; $btnGoCustom.BackColor = $cPod; $btnGoCustom.ForeColor = $cCyan; $btnGoCustom.Font = New-Object System.Drawing.Font("Consolas", 8.5, [System.Drawing.FontStyle]::Bold); $btnGoCustom.Cursor = "Hand"
    $btnGoCustom.Add_Click({ Set-HelixSector "SISTEMA" })
    $botDock.Controls.Add($btnGoCustom)

    $sair = New-Object System.Windows.Forms.Button; $sair.Text = "SAIR"; $sair.Size = New-Object System.Drawing.Size(86, 46); $sair.Location = New-Object System.Drawing.Point(692, 19); $sair.FlatStyle = "Flat"; $sair.FlatAppearance.BorderSize = 0; $sair.BackColor = $cErr; $sair.ForeColor = [System.Drawing.Color]::White; $sair.Font = New-Object System.Drawing.Font("Consolas", 9.5, [System.Drawing.FontStyle]::Bold); $sair.Cursor = "Hand"
    $sair.Add_Click({ $form.Close() })
    $botDock.Controls.Add($sair)

    # Timers & Animation Loop
    $global:progressMax = 100.0; $global:progressVal = 0.0; $global:progressTarget = 0.0; $global:pulsePos = -90
    $animTimer = New-Object System.Windows.Forms.Timer; $animTimer.Interval = 45
    $animTimer.Add_Tick({
        if ($global:tasks.Count -gt 0) {
            if ($global:progressVal -lt $global:progressTarget) {
                $step = [Math]::Max(0.002, ($global:progressTarget - $global:progressVal) * 0.015)
                $global:progressVal = [Math]::Min($global:progressTarget, $global:progressVal + $step)
                Update-CustomProgress $global:progressVal
            }
            $progressPulse.Visible = $true; $global:pulsePos += 14
            if ($global:pulsePos -gt 362) { $global:pulsePos = -90 }
            $progressPulse.Left = $global:pulsePos
            $global:helixRotor = ($global:helixRotor + 5) % 360
            $orbitalBox.Invalidate()
        } else {
            $progressPulse.Visible = $false
        }
    })
    $animTimer.Start()

    $netTimer = New-Object System.Windows.Forms.Timer; $netTimer.Interval = 2500
    $netTimer.Add_Tick({ Update-HelixNet })
    $netTimer.Start()

    $timer = New-Object System.Windows.Forms.Timer; $timer.Interval = 800
    $timer.Add_Tick({ Invoke-TickTarefas })
    $timer.Start()

    $form.Add_FormClosed({ try { $timer.Stop(); $netTimer.Stop(); $animTimer.Stop() } catch {} })

    $UI = @{
        ProgressWidth = 362; LogLineMin = 14; ThumbMin = 30
        DlgBack = $cWing; DlgPanel = $cPanel; DlgBtn = $cPod; DlgHover = $cPodHov
        DlgFore = $cText; DlgMuted = $cMuted; DlgAccent = $cAmber
        BarStart = $cAmber; StatusBatch = $cAmber; StatusSingle = $cCyan
        StatusOk = $cOk; StatusErr = $cErr; BarOk = $cOk; BarErr = $cErr
    }
    $lblRuntime = $lblRuntimeHelix
    $global:appStartTime = Get-Date
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    Reflow-Lojas $hxStoreChks
    Add-ChkVoltar
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    $netTimer.Stop(); $netTimer.Dispose(); $animTimer.Stop(); $animTimer.Dispose(); $timer.Stop(); $timer.Dispose(); $form.Dispose()
}
#PSEND
