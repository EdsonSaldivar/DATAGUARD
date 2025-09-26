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

# Instalando DATABASE
echo "INSTALANDO DATABASE"

mv /tmp/oracle/LINUX.X64_193000_db_home-003.zip /u01/app/oracle/product/193/

cd /u01/app/oracle/product/

chown -R oracle:oinstall 193/

cd 193/

unzip LINUX.X64_193000_db_home-003.zip

cd /u01/app/oracle/product/193/install/response

cp db_install.rsp db_install.rsp.bkp

cp /tmp/oracle/db_install.rsp /u01/app/oracle/product/193/install/response/db_install.rsp

cd /u01/app/oracle/product/

dos2unix /u01/app/oracle/product/193/install/response/db_install.rsp

chown -R oracle:oinstall 193/

su oracle -c "cd /u01/app/oracle/product/193 && ./runInstaller -ignorePrereq -silent -responseFile /u01/app/oracle/product/193/install/response/db_install.rsp"

cd /u01/app/oracle/product/193/

./root.sh

echo "INSTALACIÓN DE DATABASE EXITOSA"

# Editando .bash_profile de oracle

cp /home/oracle/.bash_profile /home/oracle/.bash_profile.bkp

cp /tmp/oracle/.bash_profile_oracle /home/oracle/.bash_profile

dos2unix /home/oracle/.bash_profile

chown oracle: /home/oracle/.bash_profile

# SCRIPT EXITOSO?

echo "Se ah terminado el script de automatización, verifique los .bash_profile de oracle y grid, asi como la instalación de grid y db"

echo "Ejecuta el siguiente comando para validar a grid: ps aux | grep -i ASM"

echo "Ejecuta el siguiente comando como oracle para validar la DB: which sqlplus"