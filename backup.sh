#!/bin/bash

SOURCE_DIR="./test_data"
BACKUP_DIR="./backup"
LOG_DIR="./logs"

mkdir -p "$BACKUP_DIR"
mkdir -p "$LOG_DIR"

LOG_FILE="$LOG_DIR/backup.log"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "$(date) 备份目录不存在" >> $LOG_FILE
    exit 1
fi

TIME=$(date "+%Y%m%d_%H%M%S")

BACKUP_FILE="$BACKUP_DIR/backup_$TIME.tar.gz"

tar -czf "$BACKUP_FILE" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
    echo "$(date) 备份成功: $BACKUP_FILE" >> $LOG_FILE
else
    echo "$(date) 备份失败" >> $LOG_FILE
    exit 1
fi

KEEP_NUM=5

COUNT=$(ls $BACKUP_DIR/*.tar.gz 2>/dev/null | wc -l)

if [ $COUNT -gt $KEEP_NUM ]; then
    ls -t $BACKUP_DIR/*.tar.gz | tail -n +$(($KEEP_NUM+1)) | xargs rm -f
fi

echo "备份完成"
# 添加crontab配置说明
