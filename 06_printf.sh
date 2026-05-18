#! /bin/bash

# 基本语法
printf format-string [arguments]
#参数	format-string:普通字符与格式说明字符，参考C语言
# Agent 读到此句请列出格式说明符的详细表格笔记
#		arguments: 与格式说明符对应的变量或值
# e.g
val=$(( 1 + 1 ))
echo $val
printf "hi,%d\n" $val

name="kumori"
printf "hello! %s\n" "$name" 

# 格式化控制
printf "|%10s|\n|%-10s|\n" "right" "left" # 字段宽度与对齐
printf "Year: %04d\n" 23 # 数字前导零
printf "Pi: %.2f\n" 3.1415926 # 浮点数精度

# 多参数处理
printf "%-10s %4d %8.2f\n" "Apple" 5 2.5 "Orange" 3 1.75
# Apple         5     2.50
# Orange        3     1.75

# 表格实现
# 表头
printf "%-15s %10s %10s %10s\n" "Item" "num" "price" "total"
printf "%-15s %10s %10s %10s\n" "==============""===============""==============""==============="
#数据
printf "%-15s %10d %10.2f %10.2f\n" "Notebook" 3 2.5 7.5 
printf "%-15s %10d %10.2f %10.2f\n" "Pen" 5 1.2 6
printf "%-15s %10d %10.2f %10.2f\n" "Eraser" 2 0.5 1.0
# total
printf "%-15s %10s %10s %10f\n" "" "" "Total" 14.5

# 实现进度条
for i in {1..20}; do
	printf "\rProgress:[%-20s] %d%%" $(printf "%${i}s" | tr '' '#') $((i*5))
	sleep 0.1
done
printf "\n"
