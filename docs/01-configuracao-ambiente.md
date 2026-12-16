# 01 — Configuração do ambiente

## Requisitos
- VirtualBox instalado.
- ISO/VM de Kali Linux.
- VM Metasploitable 2, alvo deliberadamente vulnerável.
- Host-only para ambas as VMs; desativar adaptadores bridge/NAT do alvo para impedir exposição acidental.
- Snapshots antes de qualquer teste.

## Checklist
- [ ] Importei as VMs.
- [ ] Configurei o adaptador host-only em ambas.
- [ ] Verifiquei que o alvo não é acessível de redes externas.
- [ ] Executei `ip -br a` em cada máquina.
- [ ] Registrei os IPs reais e tirei capturas autênticas.

Exemplo de endereços exclusivamente ilustrativos: Kali `192.168.56.10`, Metasploitable `192.168.56.20`. O DVWA pode estar disponível no alvo, conforme a imagem da VM e sua configuração.
