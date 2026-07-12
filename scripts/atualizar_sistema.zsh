#!/bin/zsh
#
echo "Atualizando Todo O Seu Sistema"

sudo pacman -Syyuu --noconfirm
flatpak update -y
yay -Syu --noconfirm


echo "Sistema Atualizado Com Sucesso"

notify-send "Script Finalizado!" "Seu PC Está Atualizado"
