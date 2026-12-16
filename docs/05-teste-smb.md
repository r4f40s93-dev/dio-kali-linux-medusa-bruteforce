# 05 — Cenário SMB: password spraying

## Conceito
Password spraying usa uma pequena quantidade de senhas comuns em um conjunto maior de usuários; isso difere da força bruta focada em uma única conta. Neste laboratório, quaisquer contas são fictícias e criadas exclusivamente para teste.

## Procedimento conceitual
1. Confirmar SMB ativo no alvo de laboratório.
2. Usar apenas a lista de usuários explicitamente autorizados e criados para a VM.
3. Definir número mínimo de tentativas e monitorar logs e alertas.
4. Identificar se o sistema diferencia falha de autenticação, bloqueio e sucesso.
5. Avaliar medidas de prevenção e documentar o comportamento observado.

## Medidas defensivas
MFA quando suportado, senhas únicas, alertas para falhas distribuídas, bloqueios graduais, políticas de senha, atualização de SMB, redução da exposição e segmentação de rede.

**Resultado:** não executado.
