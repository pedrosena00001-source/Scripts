#!/bin/zsh
#
echo "Limpando Sistema"

sudo pacman -Sc --noconfirm
sudo pacman -Rns $(pacman -Qtdq) --noconfirm

#limpar yay 
#
yay -Sc --noconfirm
yay -Rns $(yay -Qtdq) --noconfirm

#limpar flatpak

flatpak uninstall --unused -y

# Remove órfãos só se existirem
orphans=$(pacman -Qtdq 2>/dev/null)
if [[ -n "$orphans" ]]; then
    sudo pacman -Rns $orphans --noconfirm
else
    echo "Nenhum pacote órfão encontrado"
fi
