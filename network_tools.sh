#!/bin/zsh
# Network Diagnostics & Transfer

# Ping
echo "=== ping ==="
ping -c 3 localhost | tail -4
echo "-> ping tests if a host is reachable"

# Port check with nc
echo "\n=== Port check (nc) ==="
nc -zv -w 2 localhost 80 2>&1 || echo "(port 80 not open)"
echo "-> nc -zv checks if a port is open"

# SSH config example
echo "\n=== SSH config ==="
cat << 'CONF'
# ~/.ssh/config example
Host myserver
  HostName 192.168.1.100
  User deploy
  IdentityFile ~/.ssh/id_ed25519
CONF
echo "-> SSH config avoids typing long commands"

# rsync local demo
echo "\n=== rsync ==="
mkdir -p /tmp/sync_src /tmp/sync_dst
rsync -av /tmp/sync_src/ /tmp/sync_dst/ 2>&1
echo "-> rsync syncs only changed files (faster than cp)"

# scp syntax
echo "\n=== scp syntax ==="
echo "scp file.txt user@host:/remote/path/"
echo "scp -r folder/ user@host:/remote/path/"
echo "-> scp copies files securely over SSH"
