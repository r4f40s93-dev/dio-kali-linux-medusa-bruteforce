# 06 — Mitigações, aprendizado e conclusão

## Riscos identificáveis teoricamente
- Senhas curtas, comuns ou reutilizadas.
- Serviços legados e sem criptografia adequada.
- Ausência de limites de tentativas.
- Logs insuficientes para identificar padrões.
- Exposição desnecessária de serviços de autenticação.

## Medidas práticas
1. Preferir protocolos criptografados (SFTP no lugar de FTP, quando viável).
2. Adotar MFA quando o sistema for compatível.
3. Definir políticas de senhas fortes, exclusivas e gerenciadores.
4. Configurar rate limiting, bloqueios graduais e alertas.
5. Restringir acesso aos serviços por rede e menor privilégio.
6. Centralizar logs e avaliar sinais de múltiplas tentativas.
7. Atualizar softwares, endurecer configurações e desativar serviços desnecessários.

## Reflexão
O principal aprendizado esperado é que uma auditoria não depende apenas de encontrar credenciais fracas: ela deve demonstrar autorização, escopo controlado, método reproduzível, evidências verificáveis e recomendações defensivas. Neste repositório, os resultados concretos permanecem pendentes até execução local.
