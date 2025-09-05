#!/bin/bash

echo "Criando Diretorios"
cd /
mkdir arquivos
chmod 775 arquivos
cd /arquivos
mkdir publico
mkdir adm
mkdir ven
mkdir sec

echo "Criando Grupos de Usuarios"
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Direitos nos diretorios"
cd /arquivos
chown root:root publico
chown root:GRP_ADM adm
chown root:GRP_VEN ven
chown root:GRP_SEC sec
chmod 777 publico
chmod 770 adm
chmod 770 ven
chmod 770 sec


echo "Criando usuarios"
read -p "Nome do Colaborador:" nome_colaborador
echo "Bem vindo, ${nome_colaborador}!" 
read -p "Preencha seu nome completo:" nome_completo
echo "Nome Completo, ${nome_completo}!"
useradd ${nome_colaborador} -m  -c "${nome_completo}" -s /bin/bash
echo "Entre com sua senha:"
passwd ${nome_colaborador}
read -p "Nome do Grupo:" nome_grupo
usermod -G ${nome_grupo} ${nome_colaborador}

