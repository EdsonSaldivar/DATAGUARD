#!/bin/bash

cat << "EOF"
                         ____________________________________   __   ________________________________________________________________   __                                                                 
                         ___  ____/__  __ \_  ___/_  __ \__  | / /   __  ___/__  ____/__  __ )__    |_  ___/__  __/___  _/__    |__  | / /                                                                 
                         __  __/  __  / / /____ \_  / / /_   |/ /    _____ \__  __/  __  __  |_  /| |____ \__  /   __  / __  /| |_   |/ /                                                                  
                         _  /___  _  /_/ /____/ // /_/ /_  /|  /     ____/ /_  /___  _  /_/ /_  ___ |___/ /_  /   __/ /  _  ___ |  /|  /                                                                   
                         /_____/  /_____/ /____/ \____/ /_/ |_/      /____/ /_____/  /_____/ /_/  |_/____/ /_/    /___/  /_/  |_/_/ |_/                                                                    
                                                                                                                                                                                                           
                          ______          _________      _____                                    _________                         _____                    _____                        __________       
___________________ _________  /____      ______  /_____ __  /______ _______ ____  _______ _____________  /  ___________________ ______(_)     ______ ____  ___  /_____________ _________ __  /___(_)______
_  __ \_  ___/  __ `/  ___/_  /_  _ \     _  __  /_  __ `/  __/  __ `/_  __ `/  / / /  __ `/_  ___/  __  /   __  ___/  _ \_  __ `__ \_  /_______  __ `/  / / /  __/  __ \_  __ `__ \  __ `/  __/_  /_  ___/
/ /_/ /  /   / /_/ // /__ _  / /  __/     / /_/ / / /_/ // /_ / /_/ /_  /_/ // /_/ // /_/ /_  /   / /_/ /    _(__  )/  __/  / / / / /  /_/_____/ /_/ // /_/ // /_ / /_/ /  / / / / / /_/ // /_ _  / / /__  
\____//_/    \__,_/ \___/ /_/  \___/      \__,_/  \__,_/ \__/ \__,_/ _\__, / \__,_/ \__,_/ /_/    \__,_/     /____/ \___//_/ /_/ /_//_/        \__,_/ \__,_/ \__/ \____//_/ /_/ /_/\__,_/ \__/ /_/  \___/  
                                                                     /____/                                                                                                                                

EOF


# Instalando paquetes necesarios
echo "INSTALANDO PAQUETES DE ORACLE"

yum -y install dos2unix oracle-database-server-12cR2-preinstall oracleasm* kmod-oracleasm*

# Creando usuarios y grupos
echo "CREANDO GRUPOS Y USUARIOS"

groupadd oinstall 
groupadd dba 
groupadd -g 54327 asmdba
groupadd -g 54328 asmoper
groupadd -g 54329 asmadmin

useradd -g oinstall -G dba oracle 

usermod -a -G asmdba oracle

useradd -u 54331 -g oinstall -G dba,asmdba,asmoper,asmadmin,racdba grid

# Configurando directorios
echo "CREANDO DIRECTORIOS PARA ORACLE"

mkdir -p /u01/app/oracle
mkdir -p /u01/app/oracle/product/193
chown -R oracle:oinstall /u01

mkdir -p /u01/app/grid
mkdir -p /u01/app/grid/product/193
chown -R grid:oinstall /u01/app/grid
chmod -R 775 /u01

echo "PAQUETES INSTALADOS, DIRECTORIOS, GRUPOS Y USUARIOS CONFIGURADOS"

echo "USA LOS COMANDOS PARA ORACLEASM QUE ESTÁN MARCADOS EN EL ARCHIVO comandos_instalacion.sh"