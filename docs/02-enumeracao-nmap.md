# 02 — Reconhecimento com Nmap

Reconhecimento limitado ao IP autorizado do laboratório:

```bash
ping -c 3 192.168.56.20
sudo nmap -sV -p 21,80,139,445 192.168.56.20
```

O Nmap identifica portas abertas e versões aproximadas. Não assuma que um serviço está ativo apenas porque é mencionado no enunciado. Preencha aqui as portas realmente encontradas, data, configuração da VM e os logs correspondentes.

**Resultado do projeto:** aguardando execução real.
