#!/bin/bash

# Definição de Cores Vibrantes (ANSI)
RESET="\033[0m"
WHITE="\033[97m"
BLUE="\033[94m"
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"

# Fundos das Bandeiras
BG_RED="\033[41m"
BG_BLUE="\033[44m"
BG_GREEN="\033[42m"
BG_YELLOW="\033[43m"
BG_WHITE="\033[107m"

# ===========================================================
# VERIFICAÇÃO DE REQUISITOS (LINUX/MAC)
# ===========================================================
check_tools() {
    clear
    MISSING=0
    if ! command -v yt-dlp &> /dev/null; then MISSING=1; fi
    if ! command -v ffmpeg &> /dev/null; then MISSING=1; fi

    if [ $MISSING -eq 1 ]; then
        echo -e "${RED}==============================================${RESET}"
        echo -e "       ERRO: FERRAMENTAS NÃO ENCONTRADAS"
        echo -e "${RED}==============================================${RESET}"
        echo -e " O ${YELLOW}yt-dlp${RESET} ou ${YELLOW}ffmpeg${RESET} não estão instalados."
        echo -e ""
        echo -e " ${BLUE}No LINUX (Ubuntu/Debian):${RESET}"
        echo -e " sudo apt update && sudo apt install yt-dlp ffmpeg -y"
        echo -e ""
        echo -e " ${BLUE}No MAC (usando Homebrew):${RESET}"
        echo -e " brew install yt-dlp ffmpeg"
        echo -e "${RED}==============================================${RESET}"
        echo -e " Instale as ferramentas acima e abra o script novamente."
        read -p " Pressione Enter para sair..."
        exit 1
    fi
}

# Função de Resolução
set_res() {
    case $1 in
        1) res="bestvideo+bestaudio/best" ;;
        2) res="bestvideo[height<=1080]+bestaudio/best" ;;
        3) res="bestvideo[height<=720]+bestaudio/best" ;;
        4) res="bestvideo[height<=480]+bestaudio/best" ;;
        5) res="bestvideo[height<=360]+bestaudio/best" ;;
        6) res="bestvideo[height<=240]+bestaudio/best" ;;
        7) res="bestvideo[height<=144]+bestaudio/best" ;;
    esac
}

language_select() {
    clear
    echo -e ""
    echo -e "           =============================================="
    echo -e "                        CHOOSE YOUR LANGUAGE"
    echo -e "           =============================================="
    echo -e ""
    echo -e "                    1 - ${BG_BLUE}${WHITE} Eng ${RESET}${BG_WHITE}${BLUE} lish ${RESET}${BG_RED}${WHITE}  !   ${RESET}"
    echo -e ""
    echo -e "                    2 - ${BG_GREEN}${WHITE} Port ${RESET}${BG_YELLOW}${GREEN} ugu ${RESET}${BG_BLUE}${WHITE}  es  ${RESET} ${YELLOW}[ORIGINAL]${RESET}"
    echo -e ""
    echo -e "                    3 - ${BG_RED}${WHITE} Esp ${RESET}${BG_YELLOW}${RED} ano ${RESET}${BG_RED}${WHITE}  l   ${RESET}"
    echo -e ""
    echo -e "           =============================================="
    echo -ne "                          Selection: "
    read lang_choice

    case $lang_choice in
        1) MENU_EN ;;
        2) MENU_PT ;;
        3) MENU_ES ;;
        *) language_select ;;
    esac
}

# --- MENU PT ---
MENU_PT() {
    clear
    echo -e "           =============================================="
    echo -e "                INFORMAÇÕES DO CRIADOR"
    echo -e "           =============================================="
    echo -e "            Desenvolvedor: ${GREEN}BRASILEIRO${RESET}"
    echo -e "            Canal: ${YELLOW}@Pobrid${RESET}"
    echo -e "           =============================================="
    read -p " Pressione Enter para continuar..."
    while true; do
        clear
        echo "=============================================="
        echo "           NITRO DOWNLOADER - MENU (PT)"
        echo "=============================================="
        echo "1 - Baixar Vídeo (Qualidade)"
        echo "2 - Baixar Áudio (MP3)"
        echo "3 - Baixar Lista (lista.txt)"
        echo "4 - Mudar Idioma"
        echo "5 - Sair"
        read -p "-> " opt
        case $opt in
            1) read -p "Qualidade (1-7): " q; set_res $q; read -p "Link: " link; yt-dlp -f "$res" --write-thumbnail --embed-thumbnail --merge-output-format mp4 "$link"; read -p "Enter..." ;;
            2) read -p "Link MP3: " link; yt-dlp -x --audio-format mp3 --write-thumbnail --embed-thumbnail "$link"; read -p "Enter..." ;;
            3) if [ ! -f lista.txt ]; then echo "" > lista.txt; fi; echo -e "${YELLOW}Cole os links no lista.txt e salve.${RESET}"; read -p "Pressione Enter após salvar..."; yt-dlp --batch-file "lista.txt" -f "bestvideo+bestaudio/best" --merge-output-format mp4; read -p "Enter..." ;;
            4) language_select ;;
            5) exit ;;
        esac
    done
}

# --- MENU EN ---
MENU_EN() {
    clear
    echo -e "           =============================================="
    echo -e "                  CREATOR INFORMATION"
    echo -e "           =============================================="
    echo -e "            Developer: ${GREEN}BRAZILIAN${RESET}"
    echo -e "            Channel: ${YELLOW}@Pobrid${RESET}"
    echo -e "           =============================================="
    read -p " Press Enter to continue..."
    while true; do
        clear
        echo "=============================================="
        echo "           NITRO DOWNLOADER - MENU (EN)"
        echo "=============================================="
        echo "1 - Download Video"
        echo "2 - Download Audio"
        echo "3 - Download List"
        echo "4 - Change Language"
        echo "5 - Exit"
        read -p "-> " opt
        case $opt in
            1) read -p "Quality (1-7): " q; set_res $q; read -p "Link: " link; yt-dlp -f "$res" --merge-output-format mp4 "$link"; read -p "Enter..." ;;
            2) read -p "Link: " link; yt-dlp -x --audio-format mp3 "$link"; read -p "Enter..." ;;
            3) read -p "Save links in lista.txt and press Enter..."; yt-dlp --batch-file "lista.txt" --merge-output-format mp4; read -p "Enter..." ;;
            4) language_select ;;
            5) exit ;;
        esac
    done
}

# --- MENU ES ---
MENU_ES() {
    clear
    echo -e "           =============================================="
    echo -e "                INFORMACIÓN DEL CREADOR"
    echo -e "           =============================================="
    echo -e "            Creador: ${GREEN}BRASILEÑO${RESET}"
    echo -e "            Canal: ${YELLOW}@Pobrid${RESET}"
    echo -e "           =============================================="
    read -p " Presione Enter para continuar..."
    while true; do
        clear
        echo "=============================================="
        echo "           NITRO DOWNLOADER - MENU (ES)"
        echo "=============================================="
        echo "1 - Descargar Video"
        echo "2 - Descargar Audio"
        echo "3 - Descargar Lista"
        echo "4 - Cambiar Idioma"
        echo "5 - Salir"
        read -p "-> " opt
        case $opt in
            1) read -p "Calidad (1-7): " q; set_res $q; read -p "Link: " link; yt-dlp -f "$res" --merge-output-format mp4 "$link"; read -p "Enter..." ;;
            2) read -p "Link: " link; yt-dlp -x --audio-format mp3 "$link"; read -p "Enter..." ;;
            3) read -p "Guarde los links en lista.txt y presione Enter..."; yt-dlp --batch-file "lista.txt" --merge-output-format mp4; read -p "Enter..." ;;
            4) language_select ;;
            5) exit ;;
        esac
    done
}

# Execução
check_tools
language_select