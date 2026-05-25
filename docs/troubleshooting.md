# Troubleshooting Notes

This document contains basic troubleshooting notes for the Linux Admin Toolkit project.

## General checks

Check current directory:

```bash
pwd
ls -la
```

Check script permissions:

```bash
ls -l scripts/
chmod +x scripts/*.sh
```

Run scripts from the project root:

```bash
bash scripts/check_disk.sh 80
bash scripts/check_services.sh ssh ufw
bash scripts/check_updates.sh
bash scripts/parse_auth_log.sh
bash scripts/backup_rotate.sh ./backup-in ./backup-to 5
```

## Script does not run

Possible causes:

- wrong path to the script
- script file does not exist
- missing execute permission
- running from the wrong directory
- typo in script name

Useful checks:

```bash
pwd
ls -la scripts/
bash -n scripts/script_name.sh
```

## Disk check issues

If `check_disk.sh` gives unexpected results, check disk usage manually:

```bash
df -h
df /
```

Expected behavior:

- usage below threshold returns OK
- usage equal or above threshold returns warning
- non-numeric threshold returns usage/error

## Service check issues

If `check_services.sh` reports a service as inactive, check it manually:

```bash
systemctl status SERVICE_NAME --no-pager
systemctl is-active SERVICE_NAME
systemctl is-enabled SERVICE_NAME
```

Example:

```bash
systemctl status ssh --no-pager
systemctl status ufw --no-pager
```

Important difference:

- `active` means the service is running now
- `enabled` means the service should start automatically on boot

## APT update check issues

If `check_updates.sh` fails, possible causes:

- no internet connection
- broken APT repository
- APT lock is active
- insufficient permissions

Useful checks:

```bash
sudo apt update
apt list --upgradable
```

Check network:

```bash
ping -c 3 8.8.8.8
ping -c 3 archive.ubuntu.com
```

## Authentication log parser issues

`parse_auth_log.sh` tries to use:

```text
/var/log/auth.log
```

If that file is not available, the script should fall back to:

```bash
journalctl
```

Manual checks:

```bash
ls -l /var/log/auth.log
sudo tail -n 20 /var/log/auth.log
sudo journalctl -n 50 --no-pager
```

If there are different numbers between `auth.log` and `journalctl`, this can be normal because they are different logging sources with different retention and formats.

## Backup rotation issues

If `backup_rotate.sh` does not create an archive, check:

- source directory exists
- backup directory path is correct
- keep count is a number
- there is enough disk space

Manual checks:

```bash
ls -la ./backup-in
ls -la ./backup-to
df -h
```

Test setup:

```bash
mkdir -p backup-in backup-to
echo "test data" > backup-in/test.txt
bash scripts/backup_rotate.sh ./backup-in ./backup-to 5
ls -lh backup-to
```

Expected behavior:

- new `.tar.gz` archive is created
- archive name contains timestamp
- only latest N backups are kept
- older backups are removed after the limit is exceeded

## Useful debugging commands

Check last command exit code:

```bash
echo $?
```

Check Bash syntax without running the script:

```bash
bash -n scripts/script_name.sh
```

Run script with debug output:

```bash
bash -x scripts/script_name.sh
```

Check command documentation:

```bash
man bash
man systemctl
man journalctl
man tar
man find
man grep
```
