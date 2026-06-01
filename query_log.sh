#!/bin/bash

echo "===================="
echo "1. 查看监控日志"
echo "2. 查看备份日志"
echo "===================="

read -p "请选择(1/2): " choice

case $choice in
1)
    cat logs/monitor.log
    ;;
2)
    cat logs/backup.log
    ;;
*)
    echo "输入错误"
    ;;
esac
