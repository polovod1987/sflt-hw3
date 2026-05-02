# Домашнее задание к занятию «Резервное копирование»

Студент: Страхов Игорь

## Задание 1

Команда `rsync` для создания зеркальной копии домашней директории пользователя в `/tmp/backup`:

- ключ `-a` — режим архивации (рекурсивно, с правами, временами, ссылками)
- ключ `-v` — подробный вывод
- ключ `--delete` — удалять в приёмнике то, чего нет в источнике (зеркало)
- ключ `--checksum` — сверять файлы по хэш-суммам, даже если время и размер совпадают
- ключ `--exclude='.*/'` — исключить все директории, начинающиеся с точки

```bash
rsync -av --delete --checksum --exclude='.*/' /home/user/ /tmp/backup/
```

### Скриншот — Задание 1

![Задание 1](img/task1.png)

## Задание 2

Написан скрипт `~/scripts/backup.sh`, который выполняет полное зеркальное резервное копирование домашней директории пользователя в `/tmp/backup` и записывает результат в системный журнал через `logger` (тег `rsync-backup`).

### Скрипт `~/scripts/backup.sh`

```bash
#!/bin/bash
SRC="/home/user/"
DST="/tmp/backup/"
TAG="rsync-backup"

mkdir -p "$DST"
rsync -a --delete --exclude='.*/' "$SRC" "$DST"
RC=$?
if [ $RC -eq 0 ]; then
    logger -t "$TAG" "Backup of $SRC to $DST completed successfully"
else
    logger -t "$TAG" "Backup of $SRC to $DST FAILED with code $RC"
fi
exit $RC
```

### Crontab пользователя

Задача добавлена командой `crontab -e`, выполняется ежедневно в 03:00:

```cron
0 3 * * * /home/user/scripts/backup.sh
```

### Запись в системном логе

После запуска скрипта в журнале появляется запись:

```
мая 03 00:49:07 user-VirtualBox rsync-backup[5172]: Backup of /home/user/ to /tmp/backup/ completed successfully
```

Просмотр лога:

```bash
journalctl -t rsync-backup
```

### Скриншот — Задание 2

![Задание 2](img/task2.png)
