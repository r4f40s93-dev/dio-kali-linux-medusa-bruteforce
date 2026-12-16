# Auditoria de Autenticação com Kali Linux e Medusa — Laboratório DIO

![Status](https://img.shields.io/badge/status-material%20de%20estudo-blue) ![Escopo](https://img.shields.io/badge/escopo-laborat%C3%B3rio%20isolado-green)

> **Aviso de integridade acadêmica:** as capturas em `images/` são **ilustrações sintéticas geradas para fins didáticos**, não evidências de execução. Os comandos e resultados de exemplos são demonstrativos. Substitua-os por resultados próprios antes de declarar o desafio concluído.

## Objetivo

Estudar autenticação e riscos associados a tentativas repetidas de senhas utilizando Kali Linux, Medusa, Metasploitable 2 e DVWA em uma rede isolada, e documentar controles preventivos.

## Ambiente proposto

- VirtualBox com duas VMs: Kali Linux (auditoria) e Metasploitable 2 (alvo intencionalmente vulnerável).
- Adaptador de rede **host-only** em ambas, sem encaminhamento para a internet. Se necessário, rede interna para isolamento ainda maior.
- Endereços **ilustrativos**, a confirmar com `ip -br a`: Kali `192.168.56.10`, alvo `192.168.56.20`.
- Credenciais e wordlists exclusivamente fictícias e controladas.
- Nunca exponha o Metasploitable à rede pública e jamais audite hosts sem autorização.

## Fluxo de trabalho

1. **Preparação** — instalar VirtualBox, importar as VMs, configurar a rede isolada, tirar snapshots e documentar a topologia.
2. **Reconhecimento** — conferir conectividade e identificar serviços permitidos no laboratório.
3. **FTP / Medusa** — compreender os parâmetros de teste, observar a diferença entre autenticações válidas e recusadas e registrar métricas sem usar credenciais reais.
4. **DVWA / Web** — analisar formulários de login e discutir limites de tentativas, logs e proteção contra automatização.
5. **SMB / password spraying** — diferenciar tentativa concentrada em uma conta de uma senha comum testada em várias contas fictícias; avaliar políticas de bloqueio e monitoramento.
6. **Defesa** — propor medidas e comparar o comportamento antes/depois, somente com evidências obtidas no próprio laboratório.

## Comandos de reconhecimento (somente nas VMs autorizadas)

```bash
ip -br a
ping -c 3 192.168.56.20
sudo nmap -sV -p 21,80,139,445 192.168.56.20
medusa -h
medusa -d
```

> Os comandos de ajuda do Medusa mostram os módulos disponíveis. Os exercícios de autenticação devem ser executados apenas contra serviços do ambiente controlado, usando contas criadas para a prática.

## Matriz dos três cenários

| Cenário | Risco estudado | Observáveis de teste | Medidas de proteção |
| --- | --- | --- | --- |
| FTP | Senhas fracas e autenticações repetidas | Aceite/recusa, logs e tempo | SFTP, senhas robustas, restrição por IP e rate limiting |
| DVWA | Automação no formulário de login | Respostas HTTP, sessão, logs | MFA onde cabível, limites, proteção CSRF e monitoramento |
| SMB | Password spraying contra várias contas | Falhas por usuário e origem | Políticas de senha, MFA quando aplicável, alerta e segmentação |

## Evidências e resultados

Não foram realizados testes reais por este repositório. As imagens são mockups educativos com tarja **SIMULAÇÃO — NÃO É CAPTURA REAL**. Preencha a tabela abaixo depois de executar seu próprio laboratório:

| Etapa | Resultado | Evidência real |
| --- | --- | --- |
| Inicialização das VMs | Pendente | A incluir |
| Enumeração Nmap | Pendente | A incluir |
| FTP | Pendente | A incluir |
| DVWA | Pendente | A incluir |
| SMB | Pendente | A incluir |
| Mitigações | Pendente | A incluir |

## Documentação

- [Configuração do ambiente](docs/01-configuracao-ambiente.md)
- [Reconhecimento com Nmap](docs/02-enumeracao-nmap.md)
- [Cenário FTP](docs/03-teste-ftp.md)
- [Cenário DVWA](docs/04-teste-dvwa.md)
- [Cenário SMB](docs/05-teste-smb.md)
- [Mitigações e reflexões](docs/06-mitigacoes-conclusao.md)
- [Galeria de imagens ilustrativas](images/README.md)

## Referências

- [Kali Linux](https://www.kali.org/)
- [Medusa](http://www.foofus.net/jmk/medusa/medusa.html)
- [DVWA](https://github.com/digininja/DVWA)
- [Nmap](https://nmap.org/book/)

## Integridade e ética

Este material é educativo, focado em máquinas pertencentes ao autor ou explicitamente autorizadas. Não registrar credenciais reais, tokens, dados pessoais ou resultados inventados como fatos. 
