#!/bin/bash

# Запуск и проверка работоспособности
echo 'Запускается проверка раздела...'

# Переменные
VALUE="${1:-80}"
PERCENT=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

# Проверка VALUE
if [[ ! "$VALUE" =~ ^[0-9]+$ ]]; then
	echo '[1] Ошибка: лимит должен быть числом'
	exit 1
fi

# Визуальный процент занятости
echo "Текущий процент в root: $PERCENT"
echo "Указанный максимальный лимит: $VALUE"

# Основная логика проверки
if [ "$PERCENT" -lt "$VALUE" ]; then
	echo '[0] Система в порядке'
	exit 0
elif [ "$PERCENT" -ge "$VALUE" ]; then
	echo '[2] Занято больше дозволенного'
	exit 2
fi
