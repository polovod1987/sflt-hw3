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
