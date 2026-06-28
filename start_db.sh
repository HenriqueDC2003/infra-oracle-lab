#!/bin/bash
# Script de automação de startup para o ambiente de lab
export ORACLE_SID=FREE
export ORAENV_ASK=NO
. /usr/local/bin/oraenv

sqlplus / as sysdba <<EOF
STARTUP;
ALTER SYSTEM REGISTER;
EXIT;
EOF
lsnrctl start
