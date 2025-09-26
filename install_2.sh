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

# Editando bash_profile del usuario grid
echo "Editando .bash_profile de grid"

cp /home/grid/.bash_profile /home/grid/.bash_profile.bkp

cp /tmp/oracle/.bash_profile_grid /home/grid/.bash_profile

dos2unix /home/grid/.bash_profile

chown -R grid: /home/grid/.bash_profile

echo ".bash_profile de grid instalado correctamente"

# Instalando de manera silenciosa el GRID de Oracle
echo "EJECUTANDO INSTALACIÓN SILENCIOSA DE GRID"

mv /tmp/oracle/LINUX.X64_193000_grid_home-001.zip /u01/app/grid/product/193/

cd /u01/app/grid/product/

chown -R grid:oinstall 193/

cd 193/

unzip LINUX.X64_193000_grid_home-001.zip

chown -R grid:oinstall /u01/app/grid/product/193/

su grid -c "./gridSetup.sh -silent -ignorePrereq \
INVENTORY_LOCATION=/u01/app/oraInventory \
SELECTED_LANGUAGES=en \
ORACLE_BASE=/u01/app/grid \
ORACLE_HOME=/u01/app/grid/product/193 \
oracle.install.option=HA_CONFIG \
oracle.install.asm.OSDBA=asmdba \
oracle.install.asm.OSOPER=asmoper \
oracle.install.asm.OSASM=asmadmin \
oracle.install.crs.config.autoConfigureClusterNodeVIP=false \
oracle.install.asm.diskGroup.name=CRS \
oracle.install.asm.diskGroup.redundancy=EXTERNAL \
oracle.install.asm.diskGroup.diskDiscoveryString=/dev/oracleasm/disks/* \
oracle.install.asm.diskGroup.disks=/dev/oracleasm/disks/CRS1 \
oracle.install.asm.SYSASMPassword=Perro123 \
oracle.install.asm.monitorPassword=Perro123"

cd /u01/app/oraInventory
./orainstRoot.sh

cd /u01/app/grid/product/193/
./root.sh

echo "INSTALACIÓN SILENCIOSA DE GRID COMPLETA"

echo "EJECUTE LOS COMANDOS MARCADOS EN GRID EN EL ARCHIVO README.sh"