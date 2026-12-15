
#!/bin/bash
set -e

if [ -z "$SUDO_USER" ]; then
  echo "Le script n'a pas été lancé avec sudo."
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive

# Dépôt Sublime Text
mkdir -p /etc/apt/keyrings

wget -qO - https://download.sublimetext.com/sublimehq-pub.gpg \
  | tee /etc/apt/keyrings/sublimehq-pub.asc > /dev/null

cat > /etc/apt/sources.list.d/sublime-text.sources <<EOF
Types: deb
URIs: https://download.sublimetext.com/
Suites: apt/stable/
Signed-By: /etc/apt/keyrings/sublimehq-pub.asc
EOF

# Dépôt MySQL
cd /tmp

wget -q https://dev.mysql.com/get/mysql-apt-config_0.8.36-1_all.deb

DEBIAN_FRONTEND=noninteractive dpkg -i mysql-apt-config_0.8.36-1_all.deb

# Mise à jour
apt update
apt upgrade -y

# Installation des paquets
apt install -y g++ sublime-text mysql-server git

# Vérification et démarrage de MySQL
systemctl enable mysql
systemctl start mysql

echo "Installation terminée"