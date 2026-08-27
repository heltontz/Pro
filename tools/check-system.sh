#!/usr/bin/env bash
set -u
G='\033[1;32m';Y='\033[1;33m';R='\033[1;31m';N='\033[0m'
ok(){ echo -e "${G}[OK]${N} $*"; }; warn(){ echo -e "${Y}[!]${N} $*"; }; fail(){ echo -e "${R}[X]${N} $*"; }
echo "SSHPlus V40.2 - diagnóstico $(date '+%F %T')"
. /etc/os-release 2>/dev/null || true; echo "SO: ${PRETTY_NAME:-desconhecido}"; echo "Kernel: $(uname -r) | Arch: $(uname -m) | Debian arch: $(dpkg --print-architecture 2>/dev/null || echo n/a) | Bits: $(getconf LONG_BIT 2>/dev/null || echo n/a)"
for c in bash curl ip ss systemctl sshd useradd chage tar; do command -v "$c" &>/dev/null && ok "$c" || fail "$c ausente"; done
systemctl is-active --quiet ssh 2>/dev/null || systemctl is-active --quiet sshd 2>/dev/null && ok "SSH ativo" || warn "SSH não aparece como ativo"
sshd -t 2>/dev/null && ok "sshd_config válido" || fail "sshd_config com erro"
echo "Disco /: $(df -h / | awk 'NR==2{print $5" usado, "$4" livre"}')"
echo "RAM: $(free -h | awk 'NR==2{print $3"/"$2}')"
echo "Portas TCP em escuta: $(ss -lntH 2>/dev/null | wc -l)"
