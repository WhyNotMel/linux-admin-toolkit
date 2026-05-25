# Linux Basic Commands

This file contains basic Linux commands used during the Linux Admin Toolkit project.

## Navigation

```bash
pwd
ls -la
cd /path/to/directory
```

- `pwd` — shows current directory
- `ls -la` — lists files, including hidden files and permissions
- `cd` — changes current directory

## Files and directories

```bash
touch file.txt
mkdir directory
cp source target
mv old_name new_name
rm file.txt
cat file.txt
less file.txt
```

- `touch` — creates an empty file
- `mkdir` — creates a directory
- `cp` — copies files/directories
- `mv` — moves or renames files/directories
- `rm` — removes files
- `cat` / `less` — reads file content

## Disk usage

```bash
df -h
du -sh *
du -sh /var/* 2>/dev/null | sort -h | tail
```

- `df -h` — shows filesystem disk usage
- `du -sh` — shows size of files/directories
- `sort -h` — sorts human-readable sizes
- `tail` — shows the last lines of output
- `2>/dev/null` — hides error output

## Services

```bash
systemctl status ssh --no-pager
systemctl is-active ssh
systemctl is-enabled ssh
sudo systemctl restart ssh
```

- `status` — shows service status
- `is-active` — checks if service is running now
- `is-enabled` — checks if service starts on boot
- `restart` — restarts service

## Logs

```bash
journalctl -n 50 --no-pager
journalctl -u ssh -n 50 --no-pager
sudo tail -n 50 /var/log/auth.log
grep -i "failed" /var/log/auth.log
```

- `journalctl` — reads systemd logs
- `journalctl -u SERVICE` — reads logs for a specific service
- `tail -n` — shows last N lines
- `grep -i` — searches text case-insensitively

## Networking

```bash
ip a
ip route
ss -tulpn
ping -c 3 8.8.8.8
nslookup google.com
curl -I http://localhost
```

- `ip a` — shows network interfaces and IP addresses
- `ip route` — shows routing table
- `ss -tulpn` — shows listening TCP/UDP ports and processes
- `ping` — tests connectivity
- `nslookup` — checks DNS resolution
- `curl -I` — checks HTTP response headers

## Packages

```bash
sudo apt update
apt list --upgradable
sudo apt install package-name
sudo apt remove package-name
```

- `apt update` — updates package index
- `apt list --upgradable` — shows available package updates
- `apt install` — installs packages
- `apt remove` — removes packages

## Bash scripting basics

```bash
$1
$2
$@
$#
$?
```

- `$1`, `$2` — first and second script arguments
- `$@` — all script arguments
- `$#` — number of arguments
- `$?` — exit code of the last command

## Redirection

```bash
command > file.txt
command >> file.txt
command 2> errors.txt
command 2>/dev/null
command > output.txt 2>&1
```

- `>` — redirects stdout and overwrites file
- `>>` — redirects stdout and appends to file
- `2>` — redirects stderr
- `2>/dev/null` — hides errors
- `2>&1` — redirects stderr to stdout

## Backup-related commands

```bash
tar -czf archive.tar.gz directory
date +"%Y-%m-%d_%H-%M-%S"
basename /path/to/directory
find ./backups -type f -name "*.tar.gz"
```

- `tar -czf` — creates compressed `.tar.gz` archive
- `date` — generates timestamp
- `basename` — extracts final part of a path
- `find` — searches files/directories by conditions

## Useful patterns

Process command output line by line:

```bash
command | while IFS= read -r LINE; do
    echo "$LINE"
done
```

Skip first N lines using `tail`:

```bash
tail -n +6
```

This shows output starting from line 6
