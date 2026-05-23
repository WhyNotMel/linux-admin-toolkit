#!/bin/bash

# Запуск и проверка работоспособности
echo 'Запускается проверка логов...'

# Переменные
LOG_FILE='/var/log/auth.log'

# Проверка логов
if [ -e "$LOG_FILE" ]; then
	FAILED_COUNT="$(sudo grep -e 'failed' -e 'Failed password' -e 'authentication failure' "$LOG_FILE" | wc -l)"
	SUDO_COUNT="$(sudo grep 'sudo' "$LOG_FILE" | wc -l)"
	OTHER_COUNT="$(sudo grep -e 'session opened' -e 'session closed' "$LOG_FILE" | wc -l)"

	echo "Источник логов: $LOG_FILE"
	echo "Всего failed login событий: $FAILED_COUNT"
	echo "Всего sudo событий: $SUDO_COUNT"
	echo "Событий с session: $OTHER_COUNT"
	echo "Последние 10 строк логов:"
	sudo grep -e 'failed' -e 'Failed password' -e 'authentication failure' "$LOG_FILE" | tail -n 10
	exit 0
else
	FAILED_COUNT="$(sudo journalctl -g 'failed' -g 'Failed password' -g 'authentication failure' | wc -l)"
	SUDO_COUNT="$(sudo journalctl -g 'sudo' | wc -l)"
	OTHER_COUNT="$(sudo journalctl -g 'session opened' -g 'session closed' | wc -l)"

	echo "Источник логов: journalctl"
	echo "Всего failed login событий: $FAILED_COUNT"
	echo "Всего sudo событий: $SUDO_COUNT"
	echo "Событий с session: $OTHER_COUNT"
	echo "Последние 10 строк логов:"
	sudo journalctl -g 'failed' -g 'Failed password' -g 'authentication failure' | tail -n 10
	exit 0
fi
