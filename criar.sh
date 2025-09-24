#!/bin/bash
RED='\033[1;31m'
BLACK='\033[0;30m'
DARK_GRAY='\033[1;30m'
LIGHT_RED='\033[0;31m'
GREEN='\033[0;32m'
LIGHT_GREEN='\033[1;32m'
BROWN_ORANGE='\033[0;33m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
LIGHT_BLUE='\033[1;34m'
PURPLE='\033[0;35m'
LIGHT_PURPLE='\033[1;35m'
CYAN='\033[0;36m'
LIGHT_CYAN='\033[1;36m'
LIGHT_GRAY='\033[0;37m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# diretórios
certPath=/home/ca
mkdir -pv $certPath
cd $certPath
echo -e "${YELLOW}Diretório ${certPath} criado.${NC}"


# Certificados ca_server
certName="ca_server" 


# Chave privada - ca_server.key
openssl genrsa -out "$certName".key 2048
echo -e "${YELLOW}Criado o certificado ${certName}.key.${NC}"

# Certificado raiz auto assinado em PEM - ca_server.pem
emailAddress="email-test@gmail.com"
openssl req -x509 -new -nodes -key "$certName".key -sha256 -days 365 -out "$certName".pem \
-subj "/C=BR/ST=Rio/L=Niteroi/O=Ambiente de testes local/OU=IT/CN=Ambiente de testes local - Certificado Root/emailAddress=$emailAddress"
echo -e "${YELLOW}Criado o certificado ${certName}.pem.${NC}"

# Listar arquivos gerados
echo -e "${YELLOW}Listando arquivos:${NC}"
tree $certPath && ls -al $certPath
