@echo off
REM =====================================================================
REM  GERADOR/HOSPEDAGEM DO PAPEL DE PAREDE (tudo em um unico arquivo)
REM
REM  Como usar:
REM    1) Arraste o arquivo de imagem (jpg/png/bmp) para cima deste .bat,
REM       OU de um duplo-clique aqui e informe o caminho quando pedido.
REM    2) Na primeira vez que voce roda com uma imagem, este MESMO
REM       arquivo e reescrito para incluir a imagem dentro dele.
REM    3) Depois disso, suba este arquivo (gerar_GTA6_WALL.bat) para o
REM       SEU repositorio no GitHub, do mesmo jeito que ja fez com o
REM       OFF.bat do Office.
REM    4) Copie o link "raw.githubusercontent.com/..." dele e cole na
REM       variavel $GTA6_WALLPAPER_URL no script principal.
REM
REM  IMPORTANTE: a imagem que voce colocar aqui dentro e sua responsa-
REM  bilidade. Eu nao baixo nem incluo a arte oficial do GTA 6 (Jason e
REM  Lucia) porque e material protegido por direitos autorais da
REM  Rockstar/Take-Two; use apenas uma imagem que voce tenha o direito
REM  de usar e redistribuir.
REM =====================================================================

setlocal

findstr /C:"###PAYLOAD###" "%~f0" >nul
if not errorlevel 1 (
    echo.
    echo Este arquivo ja tem uma imagem embutida nele.
    echo Se quiser trocar a imagem, baixe uma copia nova deste gerador
    echo e rode de novo com a imagem desejada.
    echo.
    pause
    exit /b 0
)

set "IMG=%~1"
if "%IMG%"=="" set /p "IMG=Caminho completo da imagem (jpg/png/bmp): "
if not exist "%IMG%" (
    echo.
    echo Arquivo nao encontrado: %IMG%
    pause
    exit /b 1
)

set "RAW=%TEMP%\gta6_b64_raw_%RANDOM%.txt"
set "CLEAN=%TEMP%\gta6_b64_clean_%RANDOM%.txt"

REM certutil e um utilitario nativo do Windows (nao precisa de PowerShell nem
REM internet) que converte o arquivo para base64 em texto puro, sem risco de
REM aspas ou caracteres especiais se perderem no caminho.
certutil -encode "%IMG%" "%RAW%" >nul
if errorlevel 1 (
    echo.
    echo Falha ao converter a imagem para base64.
    del "%RAW%" >nul 2>&1
    pause
    exit /b 1
)

REM remove as linhas "-----BEGIN CERTIFICATE-----" / "-----END CERTIFICATE-----"
REM que o certutil adiciona, deixando so o base64 puro (um unico comando,
REM rapido mesmo em imagens grandes)
findstr /v /b /c:"-----" "%RAW%" > "%CLEAN%"

(
    echo.
    echo ###PAYLOAD###
    type "%CLEAN%"
) >> "%~f0"

del "%RAW%" >nul 2>&1
del "%CLEAN%" >nul 2>&1

echo.
echo Pronto! A imagem foi embutida neste mesmo arquivo: %~f0
echo Agora suba ESTE arquivo (gerar_GTA6_WALL.bat) para o seu repositorio
echo no GitHub e use o link "raw" dele na variavel $GTA6_WALLPAPER_URL
echo do script principal.
echo.
pause
exit /b 0
