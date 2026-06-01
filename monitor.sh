#!/bin/bash

LOG_DIR="./logs"
LOG_FILE="$LOG_DIR/monitor.log"

mkdir -p "$LOG_DIR"

TIME=$(date "+%Y-%m-%d %H:%M:%S")

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2+$4}')

MEM=$(free | grep Mem | awk '{printf "%.2f", $3/$2*100}')

DISK=$(df -h / | awk 'NR==2 {print $5}')

echo "===================================" >> $LOG_FILE
echo "时间: $TIME" >> $LOG_FILE
echo "CPU使用率: ${CPU}%" >> $LOG_FILE
echo "内存使用率: ${MEM}%" >> $LOG_FILE
echo "磁盘使用率: ${DISK}" >> $LOG_FILE

echo "==================================="
echo "时间: $TIME"
echo "CPU使用率: ${CPU}%"
echo "内存使用率: ${MEM}%"
echo "磁盘使用率: ${DISK}"
