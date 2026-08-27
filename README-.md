# PRO 2026 ⚡

# PATRIOTA

- NOVA VERSAO
```
apt install wget -y; bash <(wget -qO- raw.githubusercontent.com/heltontz/Pro/main/ssh-plus)

```

# SSHPlus V40 Modern

Reformulação do painel legado com foco em Debian/Ubuntu atuais, manutenção simples e menor risco operacional.

## Compatibilidade
- Debian 11, 12 e 13
- Ubuntu 20.04, 22.04 e 24.04+
- x86_64 e ARM64

## O que mudou na V40
- painel principal refeito do zero, sem `screen`, `/etc/autostart`, Python 2 ou troca forçada da versão do Python;
- instalação local e previsível, sem executar instaladores auxiliares remotos;
- gerenciamento nativo de usuários SSH com validade via `chage`;
- criar, listar, alterar senha/validade, bloquear, desbloquear e excluir usuários;
- dashboard com CPU, RAM, disco, uptime, IP, porta SSH, usuários e conexões;
- gerenciamento de serviços via `systemd`;
- visualização de conexões com `ss` no lugar de `netstat`;
- diagnóstico de sistema e validação de `sshd_config`;
- backup de arquivos críticos em `.tar.gz` com permissão 600;
- visão de firewall/UFW/nftables sem abrir portas automaticamente;
- configuração da porta SSH por `/etc/ssh/sshd_config.d/`;
- logs via `journalctl`;
- IPv6 preservado;
- nenhum `chmod 777` na instalação nova;
- módulos antigos permanecem no repositório apenas como `legacy`, sem serem instalados pela V40.

## Instalação
```bash
apt update && apt install -y git
git clone https://github.com/ScottBrabo/PR0.git
cd PR0
sudo bash ssh-plus
```

Depois:
```bash
sshplus
```
ou:
```bash
menu
```

## Segurança
A V40 não abre 80/443/3128/8080/8799 automaticamente, não desativa IPv6, não altera `python3` do sistema e não faz `apt upgrade` completo. Mudanças na porta SSH são validadas com `sshd -t` antes do restart.

## Legado
A pasta `Modulos/` contém código histórico do projeto. Recursos antigos de proxy/VPN/bots não fazem parte do núcleo V40 e devem ser migrados individualmente antes de uso em produção.
