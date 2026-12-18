#!/bin/bash

if [ -z "$1" ]; then
    echo "Erreur : tu dois donner le chemin vers le fichier que tu veux installer dans le ~/bin."
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "Erreur : le fichier n'existe pas."
    exit 1
fi

mkdir -p "$HOME/bin"

nom=$(basename "$1")

cp "$1" "$HOME/bin"
chmod +x "$HOME/bin/$nom"

chemin='export PATH="$PATH:$HOME/bin"'

if ! grep -qF "$chemin" "$HOME/.bashrc"; then
    echo "$chemin">>"$HOME/.bashrc"
else
    echo "chemin deja a jour"
fi

echo "$nom installé dans $HOME/bin"
echo "relance le terminal pour appliquer les changements"
