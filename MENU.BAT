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
set "APP_VER=v0.99"
set "ASSIST_RESUME=0"
if /I "%~1"=="/RESUME" set "ASSIST_RESUME=1"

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
cls
echo  %APP_VER%  -  %WIN_NOME% (build %WIN_BUILD%)
echo.
echo  [1] Modo FULL
echo  [2] Modo Compacto (leve, abas simples)
echo  [3] Modo Tema GTA 6
echo.
choice /c 123 /n /m "> "

if errorlevel 3 goto INICIAR_GTA6
if errorlevel 2 goto INICIAR_COMPACT
if errorlevel 1 goto INICIAR_GUI

:RETOMAR_MODO
set "UI_MODE_SALVO=GUI"
if exist "%ProgramData%\AssistenteFormatacao\modo.txt" set /p UI_MODE_SALVO=<"%ProgramData%\AssistenteFormatacao\modo.txt"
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

#PSSTART
# =====================================================================
# SEÇÃO 1: VARIÁVEIS GLOBAIS E AJUSTES DE SISTEMA (COMPARTILHADOS)
# =====================================================================
$VersaoAtual  = $env:APP_VER
$ModoExecucao = $env:UI_MODE
$WinBuild     = $env:WIN_BUILD
$WinNome      = $env:WIN_NOME
$drive        = $env:BATDRIVE
$BASE         = "$drive\Windows\Tudo"
$WINRARDIR    = "C:\Program Files\WinRAR"

$tweaksCode = @'
# 1.1 - Configuração de Energia (Não suspender durante instalações)
try {
    powercfg /change monitor-timeout-ac 0 > $null
    powercfg /change monitor-timeout-dc 0 > $null
    powercfg /change standby-timeout-ac 0 > $null
    powercfg /change standby-timeout-dc 0 > $null
    powercfg /change hibernate-timeout-ac 0 > $null
    powercfg /change hibernate-timeout-dc 0 > $null
    powercfg /hibernate off > $null
    powercfg /setactive SCHEME_CURRENT > $null
} catch {}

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

        $proc = [System.Diagnostics.Process]::Start($psi)
        if (-not $proc.WaitForExit($TimeoutSeconds * 1000)) {
            Write-Host "##INFO Tempo limite ($($TimeoutSeconds)s) atingido para $([IO.Path]::GetFileName($FilePath)). Encerrando processo para nao travar..."
            try { $proc.Kill() } catch {}
            return 1460
        }
        return [int]$proc.ExitCode
    } catch {
        return 1
    }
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
    $null = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList 'source update --disable-interactivity' -TimeoutSeconds 90
    return $true
}

function Invoke-WingetSafe {
    param([string]$Id, [int]$TimeoutSeconds = 180, [switch]$PorNome)
    [void](Ensure-WinGetInstalled)
    if (-not $global:WingetPronto) { return 1 }
    $wg = Get-WingetExecutable
    if (-not $wg) { return 1 }
    $alvo = "--id $Id"
    if ($PorNome) { $alvo = "--name `"$Id`"" }
    $wgArgs = "install --exact $alvo --source winget --silent --accept-package-agreements --accept-source-agreements --disable-interactivity"
    $code = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList $wgArgs -TimeoutSeconds $TimeoutSeconds
    # catalogo quebrado: reseta as fontes uma vez e tenta de novo
    if (@(-1978335221, -1978335217, -1978335211) -contains $code -and -not $global:WingetFontesReset) {
        $global:WingetFontesReset = $true
        Write-Host "##INFO Catalogo do WinGet com problema (ERRO 4). Reiniciando as fontes e tentando de novo..."
        $null = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList 'source reset --force --disable-interactivity' -TimeoutSeconds 60
        $null = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList 'source update --disable-interactivity' -TimeoutSeconds 90
        $code = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList $wgArgs -TimeoutSeconds $TimeoutSeconds
    }
    # falha de rede: tenta de novo (ate 3 vezes no total)
    $tent = 1
    while ((@(-2147012889, -2147012894, -2147012867, -1978335224) -contains $code) -and $tent -lt 3) {
        $tent++
        Write-Host "##INFO Falha de rede no WinGet (codigo $code). Tentativa $tent de 3 em 8s..."
        Start-Sleep -Seconds 8
        $code = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList $wgArgs -TimeoutSeconds $TimeoutSeconds
    }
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

function Backup-Drivers {
    # Exporta os drivers de terceiros instalados (DISM) para a pasta que o usuario escolheu
    param([string]$Destino = '')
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
    Write-Host "##INFO Exportando drivers para: $dest (pode demorar alguns minutos)..."
    $code = Invoke-ProcessWithTimeout -FilePath (Get-DismPath) -ArgumentList ("/Online /Export-Driver /Destination:`"$dest`"") -TimeoutSeconds 900
    $qtd = @(Get-ChildItem -LiteralPath $dest -Recurse -Filter *.inf -ErrorAction SilentlyContinue).Count
    if ($code -eq 0 -and $qtd -gt 0) {
        try { Set-Content -LiteralPath (Join-Path $dest '_BACKUP_DRIVERS.txt') -Value @("Backup de drivers - Assistente de Formatacao", "PC: $env:COMPUTERNAME", ("Data: {0:dd/MM/yyyy HH:mm}" -f (Get-Date)), "Drivers: $qtd") -Encoding UTF8 } catch {}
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
    try {
        $guid = (powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61) 2>$null
        if ($guid -match "([a-f0-9\-]{36})") { powercfg -setactive $Matches[1] 2>$null }
        else { powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c 2>$null }
        $global:LASTEXITCODE = 0
    } catch { $global:LASTEXITCODE = 0 }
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
        $null = Invoke-ProcessWithTimeout -FilePath $wg -ArgumentList "source update" -TimeoutSeconds 60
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
$appInstallHelpers = $errCatalogCode + "`r`n" + $progTableCode + "`r`n" + $appInstallHelpers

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

function Select-PastaDrivers {
    param([string]$Modo)
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    if ($Modo -eq 'Backup') {
        $dlg.Description = "Escolha ONDE salvar o backup dos drivers (de preferencia um pendrive ou HD externo). Sera criada uma subpasta com o nome do PC e a data."
        $dlg.ShowNewFolderButton = $true
    } else {
        $dlg.Description = "Escolha a pasta do backup de drivers que sera restaurado (a pasta do backup, ou a pasta que guarda varios backups)."
        $dlg.ShowNewFolderButton = $false
    }
    try {
        $ini = $env:BATDRIVE + '\'
        if (Test-Path -LiteralPath ($env:BATDRIVE + '\Backup_Drivers')) { $ini = $env:BATDRIVE + '\Backup_Drivers' }
        $dlg.SelectedPath = $ini
    } catch {}
    if ($dlg.ShowDialog($form) -eq [System.Windows.Forms.DialogResult]::OK) { return $dlg.SelectedPath }
    return $null
}

function Start-DriversBackup {
    try {
        $pasta = Select-PastaDrivers 'Backup'
        if (-not $pasta) { Log "Backup de drivers cancelado: nenhuma pasta foi escolhida."; return }
        Log ("Backup de drivers: destino escolhido = " + $pasta)
        Start-Task "Backup de Drivers" (Lote @(Passo 1 1 "Backup de Drivers" ("Backup-Drivers -Destino '" + $pasta.Replace("'", "''") + "'")))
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
function Start-Task($titulo, $script, $total = 1, [switch]$Silencioso, [switch]$SemPersistir) {
    $taskId = [guid]::NewGuid().ToString('N')
    $out = Join-Path $env:TEMP ("inst_" + $taskId + ".txt")
    $worker = Join-Path $env:TEMP ("inst_" + $taskId + ".ps1")
    $escapedOut = $out.Replace("'", "''")
    $scriptOriginal = $script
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
    [void]$global:tasks.Add(@{ Nome = $titulo; Proc = $p; Out = $out; Worker = $worker; Lido = 0; Ok = 0; Ja = 0; Erro = 0; Teste = 0; Inicio = (Get-Date); Id = $idFila; Silencioso = [bool]$Silencioso })
    if (-not $SemPersistir) { Save-FilaItem $taskId $titulo $scriptOriginal $total }

    if ($Silencioso) { Log "=== Iniciando: $titulo ==="; return }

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
            if ($t.Silencioso) { Log ("  [OK]   " + $matches[1]) } else { Log ("  [OK]   " + $matches[1] + " instalado") }
        }
        elseif ($l -match '^##JA (.+)$') { $t.Ja++; Add-RelItem $t 'JA' $matches[1] 'ja estava instalado'; Log ("  [JA]   " + $matches[1] + " ja estava instalado") }
        elseif ($l -match '^##TESTE (.+)$') { $t.Teste++; Add-RelItem $t 'TESTE' $matches[1] 'simulado, nada foi instalado'; Log ("  [TESTE] " + $matches[1] + " (simulado, nada foi instalado)") }
        elseif ($l -match '^##ERRO (.+)$') {
            $t.Erro++
            $txt = $matches[1]; $item = $txt; $det = ''
            if ($txt -match '^(.*?) \| (ERRO \d+ .*)$') { $item = $matches[1]; $det = $matches[2] }
            Add-RelItem $t 'ERRO' $item $det
            Log ("  [ERRO] " + $txt)
            if ($txt -match 'ERRO (\d+)') {
                $numErro = [int]$matches[1]
                $infErro = $ErroCatalogo[$numErro]
                if ($infErro) { Log ("         -> Como resolver o ERRO " + $numErro + ": " + $infErro.Acao + "  (duplo clique aqui abre a tabela de erros)") }
            }
        }
        elseif ($l -match '^##INFO (.+)$') { Log ("         " + $matches[1]) }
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
        shutdown.exe /r /t 60 /c "Assistente de Formatacao: tarefas concluidas. Reiniciando em 60 segundos." | Out-Null
        $resp = [System.Windows.Forms.MessageBox]::Show("Todas as tarefas terminaram.`n`nO computador vai reiniciar em 60 segundos.`n`nOK = Reiniciar agora`nCancelar = NAO reiniciar", "Reiniciar o computador", [System.Windows.Forms.MessageBoxButtons]::OKCancel, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($resp -eq [System.Windows.Forms.DialogResult]::Cancel) { shutdown.exe /a | Out-Null; Log "Reinicio cancelado pelo usuario." }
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
                Log ("=== Fim: " + $t.Nome + " (" + $durStr + ") | instalados: " + $t.Ok + " | ja tinha: " + $t.Ja + " | erros: " + $t.Erro + $sim + " ===")
                Remove-Item -LiteralPath $t.Worker -Force -ErrorAction SilentlyContinue
                $global:tasks.Remove($t)
                if ($t.Id) { Remove-FilaItem $t.Id }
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
                (Passo 1 7 "Desempenho Maximo" "Install-GamerPowerPlan"),
                (Passo 2 7 "MSI Afterburner" (W "Guru3D.Afterburner")),
                (Passo 3 7 ".NET Desktop Runtime 8" "Install-GamerDotNet8"),
                (Passo 4 7 "Visual C++ Redistributable" "Install-GamerVCRedist"),
                (Passo 5 7 "DirectX Runtimes" "Install-GamerDirectX"),
                (Passo 6 7 "Aplicativo Oficial da GPU" "Install-GamerGPUApp"),
                (Passo 7 7 ".NET Framework 3.5" "Install-GamerNetFx3")
            )) -total 7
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
        "Kit Gamer"                     = "Otimização e Runtimes para Jogos:`n1. Desempenho Máximo de Energia`n2. MSI Afterburner`n3. .NET Desktop Runtime 8`n4. Visual C++ Redistributable (AIO/MS)`n5. DirectX Runtimes (WinGet/Web/Offline)`n6. App Oficial da GPU (NVIDIA App, AMD Adrenalin ou Intel)`n7. .NET Framework 3.5";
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
        $storeItems = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet" }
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
        $modal.Controls.Add($btnOk); [void]$modal.ShowDialog($form); $modal.Dispose()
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
            "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Install-GamerNetFx3"
            ".NET Desktop Runtime 8" = "Install-GamerDotNet8"; "Visual C++ Redist." = "Install-GamerVCRedist"
            "DirectX Runtimes" = "Install-GamerDirectX"; "App Oficial da GPU" = "Install-GamerGPUApp"
            "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
            "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet")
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
        BarStart = [System.Drawing.Color]::FromArgb(0, 150, 240); StatusBatch = [System.Drawing.Color]::FromArgb(0, 255, 180); StatusSingle = [System.Drawing.Color]::FromArgb(0, 230, 255)
        StatusOk = [System.Drawing.Color]::FromArgb(0, 255, 160); StatusErr = [System.Drawing.Color]::FromArgb(255, 90, 90)
        BarOk = [System.Drawing.Color]::FromArgb(0, 210, 130); BarErr = [System.Drawing.Color]::FromArgb(220, 65, 75) }
    $lblRuntime = $lblRuntimeGuiFooter
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    $netTimer.Stop(); $netTimer.Dispose(); $animTimer.Stop(); $animTimer.Dispose(); $timer.Stop(); $timer.Dispose(); $form.Dispose()

} elseif ($ModoExecucao -eq 'GTA6') {
    # -----------------------------------------------------------------
    # PAPEL DE PAREDE OFICIAL GTA 6 (LUCIA & JASON) - FULL HD (1920x1080)
    # -----------------------------------------------------------------
    function Set-GTA6OfficialWallpaper {
        try {
            $wpDir = Join-Path $env:USERPROFILE "Pictures"
            if (-not (Test-Path -LiteralPath $wpDir)) { New-Item -ItemType Directory -Path $wpDir -Force | Out-Null }
            $wpPath = Join-Path $wpDir "GTA6_Lucia_Jason_1080p.jpg"

            $gta6B64 = @'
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
6VA81AaRkVPoFexfknFr7zSh9KbeS80GjeMIKyyI0se2EZjWXCxNYh5FFUC7eR2i58I6hMVPCodmXe1cE1lKrRScQJPrGJLi3+MjY/GNDolrK0uK1vPmKX6m
T1KtG4hGtHhslBXmGpRDSJRK3E6FTi7DrAUmrvzNXQkdklPZr0SnURXFqIUrrpv5RI4YVerXBBPZKjqqtlShRnNLcwYXE5TjEhgXFzU012qktZjcbneDrlk2
1K1ftK5eUckgVKd19+FFkW+Ea2EsYRBnOcmn8OEBGDZfKAkesO6DTmIQ4hkoGGlBVrVIXPwEOeHSgcHs/wDpDtvmIacS1fyOgG3/AIyT+6PMl/8Ak39/6M6v
GbVfcTNZa7TFLIlFtipqacStS1X7Fi/eUE9b2hB2nmnSLWerD1qWGb16Z3cQDcpJ5aR1SQ1KY+M+5MsMJck1IKXTvYjc8ob1J+VxRUV0gzCWZKScQueU8nKH
1X7raTzHW0Voa1pSflxuSPTht85JObeQ7KtuIWSFuoWLp0Fx7vhEk9mJWEnISbA72iNqyk+rpabaLbbTyUhtOyBpYA84lHT9aoWGhjOq4a2LsMrkp0/wyo89
OKnnGhM1IpXnnp0dq5lse4j7IiIp2CpHGeGadNzrq5dyRQ/KyjbIszLnMLu5Oa9wD4xog1zjlkV+EVfAik/mUrX2Zp/+/GjRuKsbaWHw0V504uqk12KbOcOa
NIuomZ+mFnClDH+KqDJi7lRmju691KjsDtFO4gcKMS4hp6K7iGblpSovuhtiSZdDcpRZS2Yi2yl21I6x6BSu5ClHOSrN3xoD1EV3iTS5asYZakZwrW1NTiEO
gG10nc+cW7PqFRVY5Iq1ulBtHmASv59Ll6LhGQbYwzTVlS6xOm3rShu684dkn3W+UJ1f6MlqdNT7iJqoPONgKrsyC1LBwKsUtJP6QWG8ev2cB4fptFlqDL01
tuiSjvaok06BaxspdtSR8oi6rw1puKsUsVrEwaqctT0dlTKM03klJZPJRSLZl357WjWXXacZtNbIou1nhYPKmGsE1XEMsuaEq5KU/sFPicdTYupTp9Wn3j0h
3RuGNfq6XlOSyKBTm0gt1Ovq9WaUOZIN9fCPSeJJedRxCVPtzswiVp1JKmaZT0IClnSyEAjKL9YxrEeEOJeL55WJMUNytIk0gpk5apqL6mkjYdm0bG/iI0Yd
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
'@
            $cleanB64 = $gta6B64 -replace '\s+', ''
            $imgBytes = [Convert]::FromBase64String($cleanB64)
            [IO.File]::WriteAllBytes($wpPath, $imgBytes)

            $wpApi = 'using System; using System.Runtime.InteropServices; public class GtaWallpaperAPI { [DllImport("user32.dll", CharSet = CharSet.Auto)] public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni); }'
            Add-Type -TypeDefinition $wpApi -ErrorAction SilentlyContinue
            try {
                $reg = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey("Control Panel\Desktop", $true)
                $reg.SetValue("WallpaperStyle", "10")
                $reg.SetValue("TileWallpaper", "0")
                $reg.Close()
            } catch {}
            [GtaWallpaperAPI]::SystemParametersInfo(0x0014, 0, $wpPath, 0x01 -bor 0x02) | Out-Null
        } catch {}
    }
    Set-GTA6OfficialWallpaper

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
    Add-GtaActionCard -Parent $pPac -X 18 -Y 16 -W 518 -H 88 -Titulo "Kit Gamer" -Sub "Desempenho Máximo • MSI Afterburner • .NET 8 • VC++ • DirectX • GPU • .NET 3.5" -IconeTipo "TabGamer" -AccentColor $cNeonCyan -Acao {
        Start-Task "Kit Gamer" (Lote @(
            (Passo 1 7 "Desempenho Maximo" "Install-GamerPowerPlan"),
            (Passo 2 7 "MSI Afterburner" (W "Guru3D.Afterburner")),
            (Passo 3 7 ".NET Desktop Runtime 8" "Install-GamerDotNet8"),
            (Passo 4 7 "Visual C++ Redistributable" "Install-GamerVCRedist"),
            (Passo 5 7 "DirectX Runtimes" "Install-GamerDirectX"),
            (Passo 6 7 "Aplicativo Oficial da GPU" "Install-GamerGPUApp"),
            (Passo 7 7 ".NET Framework 3.5" "Install-GamerNetFx3")
        )) -total 7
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
        "Battle.net"       = "Blizzard.BattleNet"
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
            "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Install-GamerNetFx3"
            ".NET Desktop Runtime 8" = "Install-GamerDotNet8"; "Visual C++ Redist." = "Install-GamerVCRedist"
            "DirectX Runtimes" = "Install-GamerDirectX"; "App Oficial da GPU" = "Install-GamerGPUApp"
            "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
            "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet")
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
        BarStart = $cNeonPink; StatusBatch = $cNeonCyan; StatusSingle = $cNeonCyan
        StatusOk = $cNeonCyan; StatusErr = $cNeonPink; BarOk = $cNeonCyan; BarErr = $cNeonPink }
    $lblRuntime = $lblRuntimeGtaFooter
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    Log "[GTA 6] Papel de parede oficial (Lucia & Jason - 1920x1080) aplicado na Area de Trabalho!"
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
                (Passo 1 7 "Desempenho Maximo" "Install-GamerPowerPlan"),
                (Passo 2 7 "MSI Afterburner" (W "Guru3D.Afterburner")),
                (Passo 3 7 ".NET Desktop Runtime 8" "Install-GamerDotNet8"),
                (Passo 4 7 "Visual C++ Redistributable" "Install-GamerVCRedist"),
                (Passo 5 7 "DirectX Runtimes" "Install-GamerDirectX"),
                (Passo 6 7 "Aplicativo Oficial da GPU" "Install-GamerGPUApp"),
                (Passo 7 7 ".NET Framework 3.5" "Install-GamerNetFx3")
            )) -total 7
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
        ".NET Framework 3.5"   = { Start-Task ".NET Framework 3.5" (Lote @(Passo 1 1 ".NET Framework 3.5" "Install-GamerNetFx3")) }
        ".NET Desktop Runtime 8" = { Start-Task ".NET Desktop Runtime 8" (Lote @(Passo 1 1 ".NET Desktop Runtime 8" "Install-GamerDotNet8")) }
        "Visual C++ Redist."   = { Start-Task "Visual C++ Redist." (Lote @(Passo 1 1 "Visual C++ Redistributable" "Install-GamerVCRedist")) }
        "DirectX Runtimes"     = { Start-Task "DirectX Runtimes" (Lote @(Passo 1 1 "DirectX Runtimes" "Install-GamerDirectX")) }
        "App Oficial da GPU"   = { Start-Task "App Oficial da GPU" (Lote @(Passo 1 1 "Aplicativo Oficial da GPU" "Install-GamerGPUApp")) }
    }

    $packageTooltips = @{
        "Kit Gamer"                   = "Otimização e Runtimes para Jogos:`n1. Desempenho Máximo de Energia`n2. MSI Afterburner`n3. .NET Desktop Runtime 8`n4. Visual C++ Redistributable`n5. DirectX Runtimes`n6. App Oficial da GPU`n7. .NET Framework 3.5";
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
        "Desempenho Máximo" = "Install-GamerPowerPlan"; ".NET Framework 3.5" = "Install-GamerNetFx3"
        ".NET Desktop Runtime 8" = "Install-GamerDotNet8"; "Visual C++ Redist." = "Install-GamerVCRedist"
        "DirectX Runtimes" = "Install-GamerDirectX"; "App Oficial da GPU" = "Install-GamerGPUApp"
        "Steam" = (W "Valve.Steam"); "Epic Games Store" = (W "EpicGames.EpicGamesLauncher"); "GOG Galaxy" = (W "GOG.Galaxy")
        "EA App" = (W "ElectronicArts.EAApp"); "Ubisoft Connect" = (W "Ubisoft.Connect"); "Battle.net" = (W "Blizzard.BattleNet")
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
    $storeItems = [ordered]@{ "Steam" = "Valve.Steam"; "Epic Games Store" = "EpicGames.EpicGamesLauncher"; "GOG Galaxy" = "GOG.Galaxy"; "EA App" = "ElectronicArts.EAApp"; "Ubisoft Connect" = "Ubisoft.Connect"; "Battle.net" = "Blizzard.BattleNet" }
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
        BarStart = [System.Drawing.Color]::FromArgb(0, 150, 240); StatusBatch = $cInfo; StatusSingle = $cInfo
        StatusOk = $cOk; StatusErr = $cErr; BarOk = [System.Drawing.Color]::FromArgb(0, 210, 130); BarErr = [System.Drawing.Color]::FromArgb(220, 65, 75) }
    $lblRuntime = $lblRuntimeGuiFooter
    $form.Show(); Update-CustomScroll
    Invoke-ChecagemInicial
    Log "Pronto. Escolha uma aba e clique no que deseja instalar."
    $timer.Start()
    [System.Windows.Forms.Application]::Run($form)
    Invoke-AoEncerrar
    try { $timer.Dispose(); $form.Dispose() } catch {}

}
#PSEND
