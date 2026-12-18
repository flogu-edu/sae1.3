#!/bin/bash

if [ -z "$1" ]; then
    echo "Erreur : tu dois donner un nom."
    exit 1
fi
if [ -d "$1" ]; then
    echo "Erreur : le dossier $1 existe déjà."
    exit 1
fi

mkdir "$1"
cd "$1"

for semestre in S1 S2 S3
do
    mkdir -p "$semestre/CM" "$semestre/TP" "$semestre/TD"
done
