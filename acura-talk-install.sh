#!/bin/bash
# ACURA Talk: installs the small program that carries members' voices to private node 1999 on the club's Hub server.
# It adds its own files only. It does not change or restart AllStar.
set -e
fail(){ echo; echo "STOPPED: $1"; echo "Nothing on AllStar was changed. Send Claude a picture of this screen."; exit 1; }
[ "$(id -u)" = 0 ] || fail "this login is not the administrator"
command -v python3 >/dev/null || fail "python3 is missing"
ss -lun | grep -q ':32001 ' || fail "node 1999 is not listening"
T=$(mktemp)
base64 -d <<'ENDOFDATA' | gzip -dc > "$T" || fail "the paste was damaged, paste it again"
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
ENDOFDATA
echo "30b5fecb577651a8fcf341217d90bf8285e10c06ca0c90f0b67736ffb7c1c826  $T" | sha256sum -c --quiet || fail "the paste was damaged, paste it again"
id acuratalk >/dev/null 2>&1 || useradd --system --no-create-home --shell /usr/sbin/nologin acuratalk
install -d -m 750 -o root -g acuratalk /etc/acura-talk
[ -s /etc/acura-talk/key ] || (umask 077; head -c 32 /dev/urandom | sha256sum | cut -c1-64 > /etc/acura-talk/key)
chown root:acuratalk /etc/acura-talk/key; chmod 640 /etc/acura-talk/key
install -m 755 -o root -g root "$T" /usr/local/bin/acura_talk.py; rm -f "$T"
cat > /etc/systemd/system/acura-talk.service <<'ENDOFUNIT'
[Unit]
Description=ACURA Talk (members talk button to node 1999)
After=network-online.target
Wants=network-online.target
[Service]
ExecStart=/usr/bin/python3 -u /usr/local/bin/acura_talk.py
User=acuratalk
Group=acuratalk
AmbientCapabilities=CAP_NET_RAW
CapabilityBoundingSet=CAP_NET_RAW
NoNewPrivileges=true
ProtectSystem=strict
ProtectHome=true
PrivateTmp=true
MemoryMax=100M
Restart=always
RestartSec=5
[Install]
WantedBy=multi-user.target
ENDOFUNIT
systemctl daemon-reload
systemctl enable acura-talk >/dev/null 2>&1
systemctl restart acura-talk
sleep 4
echo; echo "=============================================="
echo "Talk program: $(systemctl is-active acura-talk)"
echo "HUB SERVER CODE (copy this line):"
tr -d '\n' < /etc/acura-talk/key | sha256sum | cut -c1-64
echo "=============================================="
