# SSHPlus V40.3

- Dashboard reformulado para evitar desalinhamento causado por valores variáveis e sequências ANSI.
- Informações do sistema em linhas individuais com rótulos de largura fixa.
- Menu principal alinhado com `printf`.
- Cabeçalho simplificado para melhor compatibilidade com terminais antigos do Ubuntu 16.04.
- Mantido suporte a Ubuntu 16.04 i386/32-bit, amd64 e arm64.
- Versão: 40.3.0.

# V40.1.0 — Compatibilidade Ubuntu 16.04

A V40 agora detecta Ubuntu 16.04 Xenial e ativa uma camada de compatibilidade sem retirar o suporte aos sistemas modernos.

- Ubuntu 16.04+ e Debian 9+ no instalador.
- Compatível com OpenSSH 7.2p2 do Xenial.
- No Xenial, alteração da porta é feita com backup e edição validada de `/etc/ssh/sshd_config`, sem depender de `sshd_config.d`.
- Reinício do SSH possui fallback `systemctl`/`service`.
- Logs possuem fallback para `/var/log/auth.log`.
- Mantidos `ss`, `chage`, `journalctl`, `systemd` e demais ferramentas nativas quando disponíveis.
- Nenhuma porta de firewall é aberta automaticamente.
- Nenhum upgrade completo do sistema é executado.

## Segurança
Ubuntu 16.04 é uma plataforma legada. Em 2026, correções atuais do OpenSSH para Xenial são distribuídas via Ubuntu Pro/Legacy Support. Para servidor exposto à Internet, mantenha o sistema coberto por atualizações de segurança ou prefira uma LTS moderna.
