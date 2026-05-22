#!/bin/bash
set -e

mkdir -p /var/run/mysqld
chown mysql:mysql /var/run/mysqld

if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# Inicia el servidor en background para poder configurarlo
mysqld_safe --user=mysql --datadir=/var/lib/mysql --bind-address=0.0.0.0 &

# Espera a que MariaDB esté lista
sleep 5

# Crea base de datos y usuarios
mysql -u root << MYSQL_EOF
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
FLUSH PRIVILEGES;
MYSQL_EOF

echo "Base de datos inicializada"

# Espera a que el proceso de mysqld termine (foreground)
wait
