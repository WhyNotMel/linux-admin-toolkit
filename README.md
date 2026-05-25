# Linux Admin Toolkit

A small Bash-based toolkit for basic Linux system administration tasks.

## Goal

This project demonstrates practical Linux administration skills through small command-line scripts for:

- disk usage checks
- systemd service status checks
- APT update checks
- authentication log parsing
- backup creation and backup rotation

The project was created as a hands-on Linux administration lab and is focused on practical troubleshooting, automation, logs, backups, and documentation.

## Tested environment

- Ubuntu Server 24.04 LTS
- Bash
- systemd
- journalctl
- apt
- tar
- grep
- find
- tail
- sort

## Project structure

```text
linux-admin-toolkit/
├── README.md
├── .gitignore
├── scripts/
│   ├── check_disk.sh
│   ├── check_services.sh
│   ├── check_updates.sh
│   ├── parse_auth_log.sh
│   └── backup_rotate.sh
├── examples/
│   └── output.txt
└── docs/
    ├── linux-basic-commands.md
    └── troubleshooting.md
```

## Scripts

| Script		| Purpose 									|
|-----------------------|-------------------------------------------------------------------------------|
| `check_disk.sh` 	| Checks root disk usage and compares it with a threshold 			|
| `check_services.sh` 	| Checks whether selected systemd services are currently active 		|
| `check_updates.sh` 	| Checks available APT package updates 						|
| `parse_auth_log.sh` 	| Parses authentication logs and shows failed login, sudo and session events 	|
| `backup_rotate.sh` 	| Creates timestamped `.tar.gz` backups and keeps only the latest N copies 	|

## Usage

Run scripts from the project root directory.

### Disk usage check

```bash
bash scripts/check_disk.sh 80
```

### Service status check

```bash
bash scripts/check_services.sh ssh ufw
```

### APT updates check

```bash
bash scripts/check_updates.sh
```

### Authentication log parser

```bash
bash scripts/parse_auth_log.sh
```

### Backup rotation

```bash
bash scripts/backup_rotate.sh ./backup-in ./backup-to 5
```

## Example output

See [`examples/output.txt`](examples/output.txt).

## Exit codes

The scripts use basic exit codes:

| Code | Meaning 								|
|------|------------------------------------------------------------------------|
| `0`  | OK / successful execution 						|
| `1`  | Usage error or script execution error 					|
| `2`  | Warning state, for example threshold exceeded or updates available 	|

## What I practiced

- Bash scripting basics
- positional arguments
- variables and conditions
- loops and pipeline processing
- exit codes
- working with Linux services
- reading logs
- filtering command output
- creating compressed backups
- rotating old backup files

## Limitations

This is a local lab project and is not intended to replace production monitoring, backup, logging or security tools.

Current limitations:

- no central configuration file
- no logging to a separate log file
- no automated scheduling through cron or systemd timers
- no JSON output
- no advanced error handling for all edge cases
- tested only on Ubuntu Server 24.04 LTS

## Next improvements

- Add `--help` output for each script
- Add dry-run mode for backup rotation
- Add logging to file
- Add cron or systemd timer examples
- Add a small install/check script
- Improve documentation and troubleshooting notes
