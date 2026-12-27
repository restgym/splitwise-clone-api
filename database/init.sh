#!/usr/bin/env bash
# Creates the MySQL database of Splitwise Clone API when the image is built (see /infrastructure/api/restgym-mysql.sh)

source /infrastructure/api/restgym-mysql.sh

# The API connects as root with the password very-secret-password (set in entrypoint.sh), and creates its tables itself
restgym_mysql_init <<SQL
ALTER USER 'root'@'localhost' IDENTIFIED BY 'very-secret-password';
CREATE DATABASE splitwise;
SQL
