@echo off
setlocal enabledelayedexpansion

:: Ativa suporte a cores ANSI no Windows
reg add "HKCU\Console" /v VirtualTerminalLevel /t REG_DWORD /d 1 /f >nul 2>&1

:: Definição de Cores Vibrantes
set "ESC="
set "RESET=%ESC%[0m"
set "WHITE=%ESC%[97m"
set "BLUE=%ESC%[94m"
set "RED=%ESC%[91m"
set "GREEN=%ESC%[92m"
set "YELLOW=%ESC%[93m"

:: Fundos das Bandeiras
set "BG_RED=%ESC%[101m"
set "BG_BLUE=%ESC%[104m"
set "BG_GREEN=%ESC%[102m"
set "BG_YELLOW=%ESC%[103m"
set "BG_WHITE=%ESC%[107m"

:language_select
cls
echo.
echo           ==============================================
echo                        CHOOSE YOUR LANGUAGE
echo           ==============================================
echo.
echo                    1 - %BG_BLUE%%WHITE% Eng %RESET%%BG_WHITE%%BLUE% lish %RESET%%BG_RED%%WHITE%  !   %RESET%
echo.
echo                    2 - %BG_GREEN%%WHITE% Port %RESET%%BG_YELLOW%%GREEN% ugu %RESET%%BG_BLUE%%WHITE%  es  %RESET% %YELLOW%[ORIGINAL]%RESET%
echo.
echo                    3 - %BG_RED%%WHITE% Esp %RESET%%BG_YELLOW%%RED% ano %RESET%%BG_RED%%WHITE%  l   %RESET%
echo.
echo           ==============================================
echo.
set /p lang_choice="                          Selection: "

if "%lang_choice%"=="1" goto MENU_EN
if "%lang_choice%"=="2" goto MENU_PT
if "%lang_choice%"=="3" goto MENU_ES
goto language_select

:: ===========================================================
:: SEÇÃO EM PORTUGUÊS (LÍNGUA ORIGINAL)
:: ===========================================================
:MENU_PT
cls
echo.
echo           ==============================================
echo                INFORMACOES DO CRIADOR
echo           ==============================================
echo            Este programa foi desenvolvido por um
echo            criador %GREEN%BRASILEIRO%RESET%.
echo.
echo            Canal: %YELLOW%@Pobrid%RESET%
echo.
echo            [AVISO] Este script foi criado originalmente
echo            em Portugues. Se for fazer um video, por 
echo            favor, de os creditos ao canal acima.
echo           ==============================================
pause
:PT_MAIN
cls
echo ==============================================
echo           NITRO DOWNLOADER - MENU (PT)
echo ==============================================
echo 1 - Baixar Video + Thumb (Escolher Qualidade)
echo 2 - Baixar apenas AUDIO (MP3) + Thumb
echo 3 - Baixar Lista (lista.txt)
echo 4 - Atualizar Ferramentas
echo 5 - Mudar Idioma
echo 6 - Sair
echo ==============================================
set /p opt="-> "

if "%opt%"=="1" goto PT_QUAL
if "%opt%"=="2" goto PT_AUDIO
if "%opt%"=="3" goto PT_LISTA
if "%opt%"=="4" goto PT_UPDATE
if "%opt%"=="5" goto language_select
if "%opt%"=="6" exit
goto PT_MAIN

:PT_QUAL
cls
echo SELECIONE A QUALIDADE:
echo 1-4K  2-1080p  3-720p  4-480p  5-360p  6-240p  7-144p
set /p q="-> "
call :SET_RES %q%
set /p link="Cole o Link do Video: "
yt-dlp -f "%res%" --write-thumbnail --embed-thumbnail --merge-output-format mp4 %link%
echo [+] Concluido!
pause
goto PT_MAIN

:PT_AUDIO
cls
set /p link="Cole o Link para extrair MP3: "
yt-dlp -x --audio-format mp3 --write-thumbnail --embed-thumbnail %link%
echo [+] Audio baixado com sucesso!
pause
goto PT_MAIN

:PT_LISTA
cls
if not exist lista.txt (
    echo [!] Arquivo lista.txt nao encontrado. Criando...
    echo # Cole os links abaixo e salve este arquivo > lista.txt
    echo.
    echo %YELLOW%SALVE E FECHE O BLOCO DE NOTAS PARA CONTINUAR%RESET%
    echo.
    start /wait notepad.exe lista.txt
)
echo [+] Processando lista... Por favor, aguarde.
yt-dlp -a lista.txt -f "bestvideo+bestaudio/best" --write-thumbnail --embed-thumbnail --merge-output-format mp4
if %errorlevel% neq 0 (echo [!] Erro ao ler lista. Verifique os links.)
pause
goto PT_MAIN

:PT_UPDATE
cls
echo Atualizando...
yt-dlp -U
pause
goto PT_MAIN

:: ===========================================================
:: SEÇÃO EM INGLÊS (ENGLISH SECTION)
:: ===========================================================
:MENU_EN
cls
echo Welcome! Developed by @Pobrid (Brazil). Give credits!
pause
:EN_MAIN
cls
echo 1-Download Video 2-Audio 3-List 4-Update 5-Language 6-Exit
set /p opt="-> "
if "%opt%"=="1" goto EN_QUAL
if "%opt%"=="2" goto EN_AUDIO
if "%opt%"=="3" goto EN_LISTA
if "%opt%"=="4" goto EN_UPDATE
if "%opt%"=="5" goto language_select
if "%opt%"=="6" exit
goto EN_MAIN

:EN_QUAL
cls
set /p q="Quality (1-7): "
call :SET_RES %q%
set /p link="Link: "
yt-dlp -f "%res%" --write-thumbnail --embed-thumbnail --merge-output-format mp4 %link%
pause
goto EN_MAIN

:EN_AUDIO
cls
set /p link="Link: "
yt-dlp -x --audio-format mp3 --write-thumbnail --embed-thumbnail %link%
pause
goto EN_MAIN

:EN_LISTA
cls
if not exist lista.txt (
    echo # Paste links here > lista.txt
    echo %YELLOW%SAVE AND CLOSE NOTEPAD TO CONTINUE%RESET%
    start /wait notepad.exe lista.txt
)
yt-dlp -a lista.txt -f "bestvideo+bestaudio/best" --write-thumbnail --embed-thumbnail --merge-output-format mp4
pause
goto EN_MAIN

:EN_UPDATE
yt-dlp -U
pause
goto EN_MAIN

:: ===========================================================
:: SEÇÃO EM ESPANHOL (SECCIÓN ESPAÑOL)
:: ===========================================================
:MENU_ES
cls
echo ¡Bienvenido! Desarrollado por @Pobrid (Brasil).
pause
:ES_MAIN
cls
echo 1-Descargar 2-Audio 3-Lista 4-Actualizar 5-Idioma 6-Salir
set /p opt="-> "
if "%opt%"=="1" goto ES_QUAL
if "%opt%"=="2" goto ES_AUDIO
if "%opt%"=="3" goto ES_LISTA
if "%opt%"=="4" goto ES_UPDATE
if "%opt%"=="5" goto language_select
if "%opt%"=="6" exit
goto ES_MAIN

:ES_QUAL
cls
set /p q="Calidad (1-7): "
call :SET_RES %q%
set /p link="Enlace: "
yt-dlp -f "%res%" --write-thumbnail --embed-thumbnail --merge-output-format mp4 %link%
pause
goto ES_MAIN

:ES_AUDIO
cls
set /p link="Enlace: "
yt-dlp -x --audio-format mp3 --write-thumbnail --embed-thumbnail %link%
pause
goto ES_MAIN

:ES_LISTA
cls
if not exist lista.txt (
    echo # Pegue links aqui > lista.txt
    echo %YELLOW%GUARDE Y CIERRE EL BLOC DE NOTAS PARA CONTINUAR%RESET%
    start /wait notepad.exe lista.txt
)
yt-dlp -a lista.txt -f "bestvideo+bestaudio/best" --write-thumbnail --embed-thumbnail --merge-output-format mp4
pause
goto ES_MAIN

:ES_UPDATE
yt-dlp -U
pause
goto ES_MAIN

:: ===========================================================
:: FUNÇÃO AUXILIAR DE RESOLUÇÃO (GLOBAL)
:: ===========================================================
:SET_RES
if "%1"=="1" set "res=bestvideo+bestaudio/best"
if "%1"=="2" set "res=bestvideo[height<=1080]+bestaudio/best"
if "%1"=="3" set "res=bestvideo[height<=720]+bestaudio/best"
if "%1"=="4" set "res=bestvideo[height<=480]+bestaudio/best"
if "%1"=="5" set "res=bestvideo[height<=360]+bestaudio/best"
if "%1"=="6" set "res=bestvideo[height<=240]+bestaudio/best"
if "%1"=="7" set "res=bestvideo[height<=144]+bestaudio/best"
goto :eof