#!/bin/bash

# Запуск и проверка работоспособности
echo 'Запускается алгоритм создания бэкапа...'

# Начальные переменные
SOURCE_DIR="$1"
BACKUP_DIR="$2"
KEEP_COUNT="$3"
START_FROM=$(( KEEP_COUNT + 1 ))

# Проверка ввода данных
if [[ ! "$SOURCE_DIR" || ! "$BACKUP_DIR" || ! "$KEEP_COUNT" ]]; then
	echo '[1] Ошибка: данные отсутствуют'
	exit 1
fi

# Проверка переменных
if [[ ! -e "$SOURCE_DIR" ]]; then
	echo "[1] Ошибка: Директории '"$SOURCE_DIR"' не существует"
	exit 1
elif [[ ! "$KEEP_COUNT" =~ ^[0-9]+$ ]]; then
	echo '[1] Ошибка: количество бэкапов должно быть числом!'
	exit 1
fi

# Проверка backup directory
if [[ ! -e "$BACKUP_DIR" ]]; then
	touch "$BACKUP_DIR"
	echo "Бэкап-папка '"$BACKUP_DIR"' создана"
fi

# Создание бэкапа
SOURCE_NAME="$(basename "$SOURCE_DIR")"
TAR_PATH=""$BACKUP_DIR"/"$SOURCE_NAME".$(date +%Y-%m-%d_%H-%M-%S)"

echo "Создание бэкапа папки '"$SOURCE_NAME"'..."

if tar -czf "$TAR_PATH".tar.gz "$SOURCE_DIR"; then
	echo "Бэкап '"$TAR_PATH".tar.gz' создан"
else
	echo "[1] Ошибка при создании бэкапа '"$TAR_PATH".tar.gz'"
	exit 1
fi

# Работа с количеством бэкапов
echo 'Запускается проверка лимита бэкапов...'
echo 'Будут удалены следующие файлы:'

find "$BACKUP_DIR" -type f -name ""$SOURCE_NAME"*.tar.gz" | sort -Vr | tail -n +"$START_FROM" | while IFS= read -r FILE; do
	echo "$FILE"
	rm "$FILE"
done

echo 'Алгоритм создания бэкапа окончен'
