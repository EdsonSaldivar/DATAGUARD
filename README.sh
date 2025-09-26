#!/bin/bash

#    _____ _______       _____ _______ 
#   / ____|__   __|/\   |  __ \__   __|
#  | (___    | |  /  \  | |__) | | |   
#   \___ \   | | / /\ \ |  _  /  | |   
#   ____) |  | |/ ____ \| | \ \  | |   
#  |_____/   |_/_/    \_\_|  \_\ |_|   
                                     
                                     
# Bienvenido a mi proyecto de semi-automatización para la creación de un DataGuard con Oracle 19c a continuación se presentan las instrucciones de uso:

# Dentro de la carpeta encontraras varios .sh y archivos bash_profile, .zip y .rsp los cuales serán consumidos por los .sh
# Asi que no es necesario que edites alguno de estos
# Cada script contiene una instrucción final que te llevará de nuevo a este .sh ya que al ser una forma Semi-Automatizada, 
# los scripts requeriran la interacción humana para configuraciones delicadas
# TODOS LOS SCRIPTS SE EJECUTAN COMO EL USUARIO ROOT


#    ____  _____            _____ _      ______           _____ __  __ 
#   / __ \|  __ \     /\   / ____| |    |  ____|   /\    / ____|  \/  |
#  | |  | | |__) |   /  \ | |    | |    | |__     /  \  | (___ | \  / |
#  | |  | |  _  /   / /\ \| |    | |    |  __|   / /\ \  \___ \| |\/| |
#  | |__| | | \ \  / ____ \ |____| |____| |____ / ____ \ ____) | |  | |
#   \____/|_|  \_\/_/    \_\_____|______|______/_/    \_\_____/|_|  |_|

# EJECUTA EL SCRIPT install_1.sh                                                           

# ORACLEASM SE EJECUTA CON ROOT

oracleasm configure -i

# 1. Parametros a rellenar
# Default user to own the driver interface []: grid
# Default group to own the driver interface []: oinstall
# Start Oracle ASM library driver on boot (y/n) [n]: y
# Scan for Oracle ASM disks on boot (y/n): y
# Writing Oracle ASM library driver configuration: done

oracleasm init

# 2. Comprobar el estado para confirmar la configuración
oracleasm status

# 3. Asignando discos, CAMBIA LA RUTA EN CASO DE SER NECESARIO

oracleasm createdisk CRS1 /dev/sdb1
oracleasm createdisk DATA1 /dev/sdb2
oracleasm createdisk FRA1 /dev/sdb3

oracleasm listdisks

passwd grid

passwd oracle


# Ejecuta el script install_2.sh

#    _____ _____  _____ _____  
#   / ____|  __ \|_   _|  __ \ 
#  | |  __| |__) | | | | |  | |
#  | | |_ |  _  /  | | | |  | |
#  | |__| | | \ \ _| |_| |__| |
#   \_____|_|  \_\_____|_____/ 
                             
# ESTOS COMANDOS SE EJECUTAN CON GRID

# Una vez ejecutado el script install_2.sh ejecuta los siguientes comandos para terminar de instalar grid:

asmca -silent \
-configureASM \
-sysAsmPassword Perro123 \
-asmsnmpPassword Perro123 \
-diskstring '/dev/oracleasm/disks/*' \
-diskGroupName CRS \
-disk '/dev/oracleasm/disks/CRS1' \
-redundancy external

asmca -silent \
-createDiskGroup \
-diskGroupName DATA \
-diskstring '/dev/oracleasm/disks/*' \
-disk '/dev/oracleasm/disks/DATA1' \
-redundancy external

asmca -silent \
-createDiskGroup \
-diskGroupName FRA \
-diskstring '/dev/oracleasm/disks/*' \
-disk '/dev/oracleasm/disks/FRA1' \
-redundancy external

# Ejecuta el script install_3.sh COMO ROOT

na

srvctl add listener -l LSNR1521 -endpoints TCP:1521 -o /u01/app/grid/product/193/

srvctl start listener -l LSNR1521

vi listener.ora

# Reemplaza la linea de LSNR1521 por lo siguiente:

LSNR1521 =
  (DESCRIPTION_LIST =
    (DESCRIPTION =
      (ADDRESS = (PROTOCOL = TCP)(HOST = 192.168.88.147)(PORT = 1521))
    )
  )

srvctl stop listener -l LSNR1521

srvctl start listener -l LSNR1521

lsnrctl status LSNR1521

# Como root ejecuta:

firewall-cmd --permanent --add-port=1521/tcp

firewall-cmd --reload

#  _____       _______       ____           _____ ______ 
# |  __ \   /\|__   __|/\   |  _ \   /\    / ____|  ____|
# | |  | | /  \  | |  /  \  | |_) | /  \  | (___ | |__   
# | |  | |/ /\ \ | | / /\ \ |  _ < / /\ \  \___ \|  __|  
# | |__| / ____ \| |/ ____ \| |_) / ____ \ ____) | |____ 
# |_____/_/    \_\_/_/    \_\____/_/    \_\_____/|______|
                                                        
# ESTOS COMANDOS SE EJECUTAN CON EL USUARIO ORACLE
# Una vez creado el listener ejecuta el siguiente comando SOLO EN EL SERVER PRIMARIO para terminar de instalar la base de datos

dbca -silent -createDatabase \
-templateName General_Purpose.dbc \
-gdbName CDBEXAMEN \
-sid CDBEXAMEN \
-createAsContainerDatabase true \
-numberofPDBs 1 \
-pdbName PDBEXAMEN1 \
-characterSet AL32UTF8 \
-storageType ASM \
-datafileDestination +DATA \
-emConfiguration none \
-sysPassword Syst3m123* \
-systemPassword Syst3m123* \
-pdbAdminUserName PDB1 \
-pdbAdminPassword pdb4admin123* \
-recoveryAreaDestination +FRA \
-recoveryAreaSize 9216

# Edita la variable de entorno de ORACLE_SID= EN LA PRIMARIA Y SECUNDARIA por el nombre de tu base de datos que en este caso fue CDBEXAMEN 
# y recarga el bash con . .bash_profile


#   _____       _______       _____ _    _         _____  _____  
#  |  __ \   /\|__   __|/\   / ____| |  | |  /\   |  __ \|  __ \ 
#  | |  | | /  \  | |  /  \ | |  __| |  | | /  \  | |__) | |  | |
#  | |  | |/ /\ \ | | / /\ \| | |_ | |  | |/ /\ \ |  _  /| |  | |
#  | |__| / ____ \| |/ ____ \ |__| | |__| / ____ \| | \ \| |__| |
#  |_____/_/    \_\_/_/    \_\_____|\____/_/    \_\_|  \_\_____/ 

# CUANDO SE MARQUE ------------ GRID ------------ u ------------ ORACLE ------------ SE INDICA CON QUE USUARIO EJECUTAR ESA PARTE

# ----------------- ORACLE PRIMARIA ----------------- #

sql

shutdown immediate

startup mount

alter database archivelog;

alter database open;

alter database flashback on;

select log_mode,flashback_on from gv$database;

# LOG_MODE     FLASHBACK_ON
# ------------ ------------------
# ARCHIVELOG   YES

exit

sqlplus / as sysdba

alter database force logging;

exit

sqlplus / as sysdba

select thread#,group#,bytes,status from v$log;

#    THREAD#     GROUP#      BYTES STATUS
# ---------- ---------- ---------- ----------------
#          1          1  209715200 CURRENT
#          1          2  209715200 INACTIVE
#          1          3  209715200 INACTIVE

alter database add standby logfile thread 1
group 21 ('+DATA') size 209715200,
group 22 ('+DATA') size 209715200,
group 23 ('+DATA') size 209715200,
group 24 ('+DATA') size 209715200,
group 25 ('+DATA') size 209715200;

select thread#,group#,bytes,status from v$standby_log;

#    THREAD#     GROUP#      BYTES STATUS
# ---------- ---------- ---------- ----------
#          1         21  209715200 UNASSIGNED
#          1         22  209715200 UNASSIGNED
#          1         23  209715200 UNASSIGNED
#          1         24  209715200 UNASSIGNED
#          1         25  209715200 UNASSIGNED

alter system set STANDBY_FILE_MANAGEMENT=AUTO scope=both sid='*';

exit

# ----------------- GRID PRIMARIA ----------------- #

cd /u01/app/oracle/product/193/dbs/

asmcmd pwcopy /u01/app/oracle/product/193/dbs/orapwCDBEXAMEN +DATA --dbuniquename CDBEXAMEN

# ----------------- ORACLE PRIMARIA ----------------- #

srvctl modify database -d CDBEXAMEN -pwfile +DATA/CDBEXAMEN/PASSWORD/pwdcdbexamen.280.1212606297

srvctl config database -d CDBEXAMEN

# Database unique name: CDBEXAMEN
# Database name: CDBEXAME
# Oracle home: /u01/app/oracle/product/193
# Oracle user: oracle
# Spfile: +DATA/CDBEXAMEN/PARAMETERFILE/spfile.269.1212590521
# Password file: +DATA/CDBEXAMEN/PASSWORD/pwdcdbexamen.280.1212606297
# Domain:
# Start options: open
# Stop options: immediate
# Database role: PRIMARY
# Management policy: AUTOMATIC
# Disk Groups: DATA,FRA
# Services:
# OSDBA group: oinstall
# OSOPER group: oinstall
# Database instance: CDBEXAMEN

srvctl config database -d CDBEXAMEN | grep 'Password file'

export ORACLE_SID=+ASM

export ORACLE_HOME=/u01/app/grid/product/193

export PATH=$ORACLE_HOME/bin:$PATH

# ----------------- GRID PRIMARIA ----------------- #

asmcmd cp +DATA/orapwcdbexamen /tmp/passwd.CDBEXAMEN

scp /tmp/passwd.CDBEXAMEN oracle@192.168.88.148:/tmp/

# ----------------- ORACLE PRIMARIA ----------------- #

sqlplus / as sysdba

create pfile='/tmp/initCDBEXAMEN.ora' from spfile;

scp /tmp/initCDBEXAMEN.ora oracle@192.168.88.148:/tmp/

exit

# ----------------- ORACLE PRIMARIA Y STANDBY ----------------- #

na

vi tnsnames.ora

CDBEXAMEN =
        (DESCRIPTION =
                (ADDRESS = (PROTOCOL = TCP)(HOST = 192.168.88.147)(PORT = 1521))
                (CONNECT_DATA =
                        (SERVER = DEDICATED)
                        (SERVICE_NAME = CDBLAB2)(UR=A)
                )
        )

CDBEXAMENDR =
        (DESCRIPTION =
                (ADDRESS = (PROTOCOL = TCP)(HOST = 192.168.88.148)(PORT = 1521))
                (CONNECT_DATA =
                        (SERVER = DEDICATED)
                        (SERVICE_NAME = CDBLAB2DR)(UR=A)
                )
        )

tns

tnsping CDBEXAMEN

tnsping CDBEXAMENDR
# ----------------- ORACLE STANDBY ----------------- #

mkdir -p /u01/app/oracle/admin/CDBEXAMENDR/adump

srvctl add database -db CDBEXAMENDR -oraclehome /u01/app/oracle/product/193

# ----------------- GRID STANDBY ----------------- #

asmcmd --privilege sysdba pwcopy -f --dbuniquename CDBEXAMENDR /tmp/passwd.CDBEXAMEN +DATA/CDBEXAMENDR/PASSWORD/orapwCDBEXAMENDR

# ----------------- ORACLE STANDBY ----------------- #

vi /home/oracle/.bash_profile

# Colocar en el ORACLE_SID=CDBEXAMENDR

vi /tmp/initCDBEXAMEN.ora

#El archivo debe contener algo parecido a esto:

*.audit_file_dest='/u01/app/oracle/admin/CDBEXAMENDR/adump'
*.audit_trail='db'
*.compatible='19.0.0'
*.control_files='+DATA/CDBEXAMENDR/CONTROLFILE/current.260.1212589905','+FRA/CDBEXAMENDR/CONTROLFILE/current.256.1212589907'
*.db_block_size=8192
*.db_create_file_dest='+DATA'
*.db_name='CDBEXAME'
*.db_recovery_file_dest='+FRA'
*.db_recovery_file_dest_size=9216m
*.db_unique_name='CDBEXAMENDR'
*.diagnostic_dest='/u01/app/oracle'
*.enable_pluggable_database=true
*.nls_language='AMERICAN'
*.nls_territory='AMERICA'
*.open_cursors=300
*.pga_aggregate_target=767m
*.processes=300
*.remote_login_passwordfile='EXCLUSIVE'
*.sga_target=2301m
*.standby_file_management='AUTO'
*.undo_tablespace='UNDOTBS1'

sql

startup pfile='/tmp/initCDBEXAMEN.ora' nomount;

create spfile='+DATA' from pfile='/tmp/initCDBEXAMEN.ora';

shut immediate;

exit

# ----------------- GRID STANDBY ----------------- #

# Navega en asmcmd hasta encontrar el archivo spifle
asmcmd

# ----------------- ORACLE STANDBY ----------------- #

# Usa la ruta que obtuviste del spfile en el ultimo parametro del siguiente comando
srvctl modify database -d CDBEXAMENDR -spfile +DATA/CDBEXAMENDR/PARAMETERFILE/spfile.257.1212665557

sql

startup nomount

#Para evitar que salga un error con rman, hay que poner lo siguiente EN SQL. En valor tiene que salir en TRUE
alter system set enable_pluggable_database=true scope=spfile;

show parameter enable_pluggable_database

shut immediate

startup mount

show parameter enable_pluggable_database

exit

rman target/

restore standby controlfile from service 'cdbexamen';

alter database mount;

cd

touch restore.sh

export ORACLE_SID=CDBEXAMENDR
export ORACLE_BASE=/u01/app/oracle
export ORACLE_HOME=/u01/app/oracle/product/193
export DATE=$(date +%y-%m-%d_%H%M%S)

rman target / log=/home/oracle/CDBEXAMENDR_${DATE}.log << EOF
run {
allocate channel c1 type disk;
allocate channel c2 type disk;
allocate channel c3 type disk;
allocate channel c4 type disk;
restore database from service 'CDBLAB2' section size 64G;
release channel c1;
release channel c2;
release channel c3;
release channel c4;
}
EOF

./restore.sh

# ----------------- ROOT STANDBY ----------------- #

# Revisar logs del script:

tail -f /home/oracle/CDBEXAMENDR_${DATE}.log

# ----------------- ORACLE STANDBY ----------------- #

# Una vez que el script termine de ejecutarse podemos comprobar que la migración fue exitosa con las siguientes consultas sql

sql

show pdbs

#Sí las 2 pdbs se muestran la base de datos se migró exitosamente y ahora sigue limpiar los Online Redo Logs 

sqlplus / as sysdba

begin
for log_cur in ( select group# group_no from v$log )
loop
execute immediate 'alter database clear logfile group '||log_cur.group_no;
end loop;
end;
/

begin
for log_cur in ( select group# group_no from v$standby_log )
loop
execute immediate 'alter database clear logfile group '||log_cur.group_no;
end loop;
end;
/

# ----------------- ORACLE STANDBY Y PRIMARIA ----------------- #

sqlplus / as sysdba

alter system set log_archive_config='DG_CONFIG=(CDBEXAMEN,CDBEXAMENDR)' scope=both sid='*';

# ----------------- ORACLE PRIMARIA ----------------- #

alter system set LOG_ARCHIVE_DEST_2='SERVICE="CDBEXAMENDR" ASYNC VALID_FOR=(ONLINE_LOGFILES,PRIMARY_ROLE) DB_UNIQUE_NAME="CDBEXAMENDR"' scope=both sid='*';

# ----------------- GRID STANDBY ----------------- #

# Valida que el rol de la base de datos sea standby sí no la setea con el segundo comando y vuelve a usar este para validar:
srvctl config database -db CDBEXAMENDR

srvctl modify database -db CDBEXAMENDR -r physical_standby

# ----------------- ORACLE STANDBY ----------------- #

# Ve a tu archivo tnsnames.ora y haz que se vea parecido a lo siguiente:

na

vi tnsnames.ora

CDBEXAMEN =
  (DESCRIPTION =
    (ADDRESS = (PROTOCOL = TCP)(HOST = 192.168.88.147)(PORT = 1521))
    (CONNECT_DATA =
      (SERVER = DEDICATED)
      (SERVICE_NAME = CDBEXAMEN)(UR=A)
    )
  )

CDBEXAMENDR =
        (DESCRIPTION =
                (ADDRESS = (PROTOCOL = TCP)(HOST = 192.168.88.148)(PORT = 1521))
                (CONNECT_DATA =
                        (SERVER = DEDICATED)
                        (SERVICE_NAME = CDBEXAMENDR)(UR=A)
                )
        )

LISTENER_STBY =
        (DESCRIPTION =
                (ADDRESS = (PROTOCOL = TCP)(HOST = 192.168.88.148)(PORT = 1521))
        )

# Ejecuta los siguientes comandos para agregar el LISTENER_STBY a la base de datos
export ORACLE_SID=CDBEXAMENDR
export ORACLE_HOME=/u01/app/oracle/product/193
export PATH=$ORACLE_HOME/bin:$PATH

sqlplus / as sysdba

ALTER SYSTEM SET LOCAL_LISTENER='LISTENER_STBY' SCOPE=BOTH;

ALTER SYSTEM REGISTER;

# Espera unos segundos y deberías de poder ver la base de datos como READY en el listener

# ----------------- GRID STANDBY ----------------- #

lsnrctl status LSNR1521

# [grid@oracletest5 ~]$ lsnrctl status LSNR1521

# LSNRCTL for Linux: Version 19.0.0.0.0 - Production on 24-SEP-2025 15:03:35

# Copyright (c) 1991, 2019, Oracle.  All rights reserved.

# Connecting to (DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST=192.168.88.148)(PORT=1521)))
# STATUS of the LISTENER
# ------------------------
# Alias                     LSNR1521
# Version                   TNSLSNR for Linux: Version 19.0.0.0.0 - Production
# Start Date                24-SEP-2025 14:25:02
# Uptime                    0 days 0 hr. 38 min. 34 sec
# Trace Level               off
# Security                  ON: Local OS Authentication
# SNMP                      OFF
# Listener Parameter File   /u01/app/grid/product/193/network/admin/listener.ora
# Listener Log File         /u01/app/grid/diag/tnslsnr/oracletest5/lsnr1521/alert/log.xml
# Listening Endpoints Summary...
#   (DESCRIPTION=(ADDRESS=(PROTOCOL=tcp)(HOST=192.168.88.148)(PORT=1521)))
# Services Summary...
# Service "CDBEXAMENDR" has 1 instance(s).
#   Instance "CDBEXAMENDR", status READY, has 1 handler(s) for this service...
# Service "pdbexamen1" has 1 instance(s).
#   Instance "CDBEXAMENDR", status READY, has 1 handler(s) for this service...

# ----------------- ORACLE PRIMARIA ----------------- #

set line 210

select INST_ID, STATUS, ERROR from gv$archive_dest where dest_id=2 order by 1; # debes obtener el siguiente output:

#    INST_ID STATUS    ERROR
# ---------- --------- -----------------------------------------------------------------
#          1 VALID

alter system set log_archive_dest_state_2='defer' scope=both sid='*';

alter system set log_archive_dest_state_2='enable' scope=both sid='*';

exit

#  __      __     _      _____ _____          _____ _____  __  _   _ 
#  \ \    / /\   | |    |_   _|  __ \   /\   / ____|_   _|/_/ | \ | |
#   \ \  / /  \  | |      | | | |  | | /  \ | |      | | / _ \|  \| |
#    \ \/ / /\ \ | |      | | | |  | |/ /\ \| |      | || | | | . ` |
#     \  / ____ \| |____ _| |_| |__| / ____ \ |____ _| || |_| | |\  |
#      \/_/    \_\______|_____|_____/_/    \_\_____|_____\___/|_| \_|
                                                                   
# ----------------- ORACLE NO ESTOY MUY SEGURO SÍ ESTE COMANDO ES NECESARIO ------------------ #                                                                   
srvctl modify database -d CDBEXAMENDR -s "read only" -r physical_standby

# COMPROBACIÓN DE DATAGUARD

# ----------------- ORACLE STANDBY ----------------- #

# Sí esta consulta resulta bien, se demuestra que el DATAGUARD ESTÁ FUNCIONANDO

sql

set lines 333
select db.DATABASE_ROLE, db.DB_UNIQUE_NAME INSTANCE, ins.instance_name, db.OPEN_MODE, db.PROTECTION_MODE, db.PROTECTION_LEVEL, to_char(ins.STARTUP_TIME,'DD/MM/YYYY HH24:MI:SS') STARTUP, db.SWITCHOVER_STATUS from gV$DATABASE db join gv$instance ins ON db.INST_ID = ins.INST_ID;

# ----------------- GRID STANDBY Y PRIMARIA ----------------- #


# Si los archives son los mismos en ambas de igual forma se demuestra que el dataguard está funcionando

asmcmd

cd FRA/CDBEXAMENDR/ARCHIVELOG/2025_09_24 # deben exister Archives tanto en primaria como en standby


####################### CONSULTAS IMPORTANTES PARA VALIDAR DATAGUARD ########################

# Validar standby, debe dar el siguiente output:

sqlplus / as sysdba

set lines 333
select db.DATABASE_ROLE, db.DB_UNIQUE_NAME INSTANCE, ins.instance_name, db.OPEN_MODE, db.PROTECTION_MODE, db.PROTECTION_LEVEL, to_char(ins.STARTUP_TIME,'DD/MM/YYYY HH24:MI:SS') STARTUP, db.SWITCHOVER_STATUS from gV$DATABASE db join gv$instance ins ON db.INST_ID = ins.INST_ID;

# DATABASE_ROLE    INSTANCE                       INSTANCE_NAME    OPEN_MODE            PROTECTION_MODE      PROTECTION_LEVEL     STARTUP      SWITCHOVER_STATUS
# ---------------- ------------------------------ ---------------- -------------------- -------------------- -------------------- ------------------- --------------------
# PHYSICAL STANDBY CDBEXAMENDR                    CDBEXAMENDR      MOUNTED            MAXIMUM PERFORMANCE  MAXIMUM PERFORMANCE  24/09/2025 14:33:58 NOT ALLOWED


sqlplus / as sysdba

# Validar el estado en el que se encuentra la base de datos (READ ONLY o MOUNTED)

SELECT OPEN_MODE FROM V$DATABASE;

# Para pasar la base de datos de READ ONLY a MOUNTED ejecuta los siguientes comandos:

shutdown immediate;

startup mount;

ALTER DATABASE RECOVER MANAGED STANDBY DATABASE DISCONNECT FROM SESSION;

SELECT THREAD#, SEQUENCE#, APPLIED FROM V$ARCHIVED_LOG ORDER BY 2 DESC; # Valida las secuencias pendientes

SELECT PROCESS, STATUS, THREAD#, SEQUENCE#, DELAY_MINS FROM V$MANAGED_STANDBY WHERE PROCESS LIKE 'MRP%'; # Valida las secuencias pendientes

# Si el STATUS es WAIT_FOR_LOG, significa que el MRP está esperando que el log de la secuencia 9 sea recibido desde la base de datos primaria.

# Si el STATUS es APPLYING_LOG, el MRP está aplicando el log actualmente.

# Si el PROCESS no aparece, el MRP se detuvo por alguna razón.

# Para pasar la base de datos de MOUNTED a READ ONLY ejecuta los siguientes comandos:

ALTER DATABASE RECOVER MANAGED STANDBY DATABASE CANCEL;

ALTER DATABASE OPEN READ ONLY;

# Crear tabla en primaria con registro:

CREATE TABLE prueba_dataguard (
    id NUMBER,
    mensaje VARCHAR2(100),
    fecha DATE
);

INSERT INTO prueba_dataguard VALUES (1, 'Replicacion exitosa', SYSDATE);

# Validar la tabla en la base de datos standby (LA BASE DEBE ESTAR EN MODO READ ONLY PARA PODER CONSULTAR)

SELECT TABLE_NAME FROM DBA_TABLES WHERE TABLE_NAME = 'PRUEBA_DATAGUARD';

