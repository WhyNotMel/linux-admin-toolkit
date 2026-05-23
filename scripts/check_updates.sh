#!/bin/bash

# Запуск и проверка работоспособности
echo 'Запускается проверка обновлений...'

# Проверка обновлений
if sudo apt update -qq > /dev/null 2>&1; then
	if UPDATES_LIST="$(apt list --upgradable 2>/dev/null)"; then
		UPDATES_COUNT="$(printf '%s/n' "$UPDATES_LIST" | grep -v 'Listing...' | wc -l)"
		if [ "$UPDATES_COUNT" -eq 0 ]; then
			echo 'Доступных обновлений нет'
			echo '[0] Система актуальна'
			exit 0
		else
			echo "Доступно обновлений: $UPDATES_COUNT"
			echo "$(printf '%s/n' "$UPDATES_LIST" | grep -v 'Listing...' | head -n 20)"
			echo '[2] Доступны обновления'
			exit 2
		fi
	else
		echo '[1] Ошибка при выводе списка обновлений'
		exit 1
	fi
else
	echo '[1] Ошибка при чтении обновлений'
	exit 1
fi
