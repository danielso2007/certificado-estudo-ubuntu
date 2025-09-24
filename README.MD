# Gerar Certificados CA (Autoridade de Certificado)

Um estudo simples para criar CA (Autoridade de Certificado) no Ubuntu.

Para gerar os certificados do CA, execute o script `criar.sh`, Será crido na pasta `home/ca` os arquivos `ca_server.key` e `ca_server.pem`.

**Obs.:** Para a criação dos certificados, será preciso instalar algumas dependências. Para isso, execute o script `dependencias.sh`.

# Adicionar certificado no Google Chrome (Ubuntu)

O Chrome no Ubuntu não usa o repositório de certificados do sistema.  
Ele mantém os certificados no **NSS Database do usuário**, em `~/.pki/nssdb`.  
Para gerenciar, usamos a ferramenta `certutil` (pacote `libnss3-tools`).

---

## 1. Instalar dependências

```bash
sudo apt-get update
sudo apt-get install libnss3-tools
```


## 2. Criar (ou recriar) o banco de certificados do Chrome

Se não existir:


```bash
mkdir -p ~/.pki/nssdb
certutil -N -d sql:$HOME/.pki/nssdb
```

> Ele pedirá senha do banco de certificados (pode deixar em branco e só apertar Enter).


## 3. Adicionar certificado

Supondo que você tenha um certificado raiz em ca_server.pem:


```bash
certutil -d sql:$HOME/.pki/nssdb -A -t "C,," -n "Minha Autoridade Test" -i ca_server.pem
```

- `-d sql:$HOME/.pki/nssdb` → usa formato SQLite (recomendado, Chrome moderno)
- `-A` → adiciona certificado
- `-t "C,,"` → indica que é CA confiável para sites SSL
- `-n "Minha Autoridade Test"` → apelido do certificado
- `-i ca_server.pem` → arquivo do certificado (PEM ou DER)

# 4. Validar se foi importado

```bash
certutil -L -d sql:$HOME/.pki/nssdb
```

Você deve ver algo como:

```bash
Certificate Nickname                                         Trust Attributes
                                                             SSL,S/MIME,JAR/XPI

Minha Autoridade Test                                        C,, 
```

# 5. Reinicie o Chrome

Feche todas as janelas e abra de novo. O certificado deve ser reconhecido.

# 6. Referência rápida: valores do parâmetro -t

A flag `-t` define os atributos de confiança do certificado:

| Valor    | Significado |
| -------- | ------- |
| `C,,` | CA confiável para SSL/TLS (HTTPS) |
| `,,` | Nenhuma confiança (apenas armazenado) |
| `C,C,C` | CA confiável para SSL, email e autenticação de código |
| `P,,` | Certificado de servidor confiável (SSL Server) |
| `,,P` | Certificado de cliente confiável (SSL Client) |
| `T,,` | Certificado temporário |


🔹 O formato é três campos separados por vírgula:
1. SSL
2. Email
3. Assinatura de código

Exemplo:
- `"C,,"` → Confiança somente em SSL
- `"C,C,C"` → Confiança total (SSL, email, código)

# 🔎 Conferir dentro do Chrome

Abra no navegador:
`chrome://settings/certificates`

- Vá até a aba Autoridades (Authorities) → deve aparecer sua CA raiz.
- Na aba Suas Certificações (Your Certificates) → aparece certificado de cliente (se houver).