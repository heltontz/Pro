# Changelog

## v39 — 2026-08-27

- Bootstrap refeito com `set -Eeuo pipefail` e mensagens de erro consistentes.
- Compatibilidade declarada com Debian 11/12/13 e Ubuntu 20.04/22.04/24.04+.
- Detecção atualizada de x86_64 e ARM64.
- Corrigida mensagem de root que imprimia `{RED}`/`{SCOLOR}` literalmente.
- Instalação local priorizada quando o repositório foi clonado.
- Download remoto passou a usar HTTPS, `curl -fL`, timeout e tentativas automáticas.
- Removido `chmod 777`; instaladores usam permissões 755/700.
- `apt upgrade` deixou de ser obrigatório e pode ser habilitado com `SSHPLUS_FULL_UPGRADE=1`.
- IPv6 não é mais desabilitado por padrão; pode ser desabilitado explicitamente com `SSHPLUS_DISABLE_IPV6=1`.
- Dependências básicas modernas adicionadas ao bootstrap.
- Adicionado `tools/check-system.sh` para diagnóstico antes da instalação.
- README atualizado com instalação por Git e opções da v39.

### Próxima etapa recomendada

Migrar módulos legados que usam `service`, `screen`, `netstat`, `/etc/autostart` e regras extensas de `iptables` para unidades `systemd`, `ss`/`ip` e `nftables`, testando módulo por módulo para não quebrar instalações existentes.
