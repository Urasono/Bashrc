#!/usr/bin/env bash

# If not running interactively, don't do anything
[[ himBHs != *i* ]] && return
alias ls='ls --color=auto'
alias l="ls -l"
alias la="ls -a"
alias up="pacman -Syu"
alias ouvir="mpv --no-video --ytdl-format='bestaudio[ext=m4a]/bestaudio'"
alias ver="mpv --ytdl-format='bestvideo[height<=720][vcodec^=avc1][ext=mp4]+bestaudio[acodec^=mp4a]/best'"
PS1='\[\e[1;95m\]\u@\h\[\e[0m\] \[\e[\e[1;93m\]\w\[\e[0m\]\n\[\e[38;5;46m\]╰➜\[\e[0m\] $ '
# PS1='[\u@\h \W]$ '

check() {
    if [ $# -eq 0 ]; then
        echo "Uso: check arquivo.py"
        return 1
    fi

    black "$@" && flake8 "$@"
}
