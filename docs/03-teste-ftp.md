# 03 — Cenário FTP e Medusa

## Objetivo didático
Estudar como autenticações repetidas afetam um serviço de FTP em um alvo autorizado e como identificar falhas nas políticas de proteção.

## Preparação
1. Confirmar a existência de FTP pelo Nmap.
2. Criar ou selecionar uma conta exclusivamente de laboratório.
3. Preparar wordlist fictícia pequena, sem senhas reais.
4. Consultar a ajuda local do Medusa com `medusa -h` e os módulos com `medusa -d`.
5. Registrar tentativas recusadas, eventual acesso permitido, horário e logs, sem divulgar senhas.

## Registro de teste
| Campo | Preenchimento |
|---|---|
| IP de laboratório | A confirmar |
| Serviço e porta | A confirmar |
| Conta de teste | A confirmar |
| Limite de tentativas configurado | A confirmar |
| Resultado | **Não executado** |

## Mitigações propostas
Desativar FTP não criptografado, preferir SFTP, senhas longas e exclusivas, restrição de IPs, monitoramento e limites de tentativas. 
