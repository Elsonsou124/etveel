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
set "APP_VER=v1.00"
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
function Start-Task($titulo, $script, $total = 1, [switch]$Silencioso, [switch]$SemPersistir, [switch]$Mudo, [scriptblock]$AoFinalizar) {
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
                if (-not $t.Mudo) { Log ("=== Fim: " + $t.Nome + " (" + $durStr + ") | instalados: " + $t.Ok + " | ja tinha: " + $t.Ja + " | erros: " + $t.Erro + $sim + " ===") }
                Remove-Item -LiteralPath $t.Worker -Force -ErrorAction SilentlyContinue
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
        DlgBack = [System.Drawing.Color]::FromArgb(28, 30, 38); DlgPanel = [System.Drawing.Color]::FromArgb(18, 20, 26); DlgBtn = [System.Drawing.Color]::FromArgb(45, 48, 58); DlgHover = [System.Drawing.Color]::FromArgb(60, 65, 80)
        DlgFore = [System.Drawing.Color]::FromArgb(245, 248, 252); DlgMuted = [System.Drawing.Color]::FromArgb(165, 180, 200); DlgAccent = [System.Drawing.Color]::FromArgb(0, 150, 240)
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
        DlgBack = $cBgMain; DlgPanel = $cBgDark; DlgBtn = $cBtnDark; DlgHover = $cBtnHover
        DlgFore = $cTextLight; DlgMuted = $cMute; DlgAccent = $cInfo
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
