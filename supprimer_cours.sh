#!/bin/bash

if [ -z "$1" ]; then
    echo "Erreur : tu dois donner un nom."
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Erreur : le dossier $1 n'existe pas."
    exit 1
fi

echo "voulez vous vraiment supprimmer $1 (y/n)?"
read reponse

if [ "$reponse" = "y" || "$reponse" = "yes" ]; then
    rm -r "$1"
    echo "fait !"
else 
    echo "Suppression annulée."
    exit 0
fi 
