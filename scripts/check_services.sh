#!/bin/bash

# Запуск и проверка работоспособности
echo 'Запускается проверка сервисов...'

# Переменная-тест
INAC="0"

# Проверка наличия аргументов:
if [ "$#" -lt 1 ]; then
	echo '[1] Ошибка: сервисы не введены'
	exit 1
fi

# Получение аргументов:
for ARG in "$@"; do
	TEST=$(systemctl is-active "$ARG")
	echo "Сервис $ARG: $TEST"
	if [ "$TEST" != "active" ]; then
		INAC=$(("$INAC" + 1))
	fi
done

if [ "$INAC" -gt "0" ]; then
	echo '[2] Не все сервисы активны сейчас'
	exit 2
else
	echo '[0] Все сервисы сейчас активны'
	exit 0
fi
