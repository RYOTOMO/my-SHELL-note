#! /bin/bash

test EXPRESSION
[ EXPRESSION ]

file="/etc/passwd"
if [ -e "$file" ]; then
	echo -n "$file存在"
	if [ -r "$file" ]; then
		echo "且可读"
	fi
else
	echo "$file不存在"
fi

# agent 看到这行后，在笔记中生成对test和[  ]的含义总结归纳
#

# 可用于数值比较
# 可用于字符串比较
# 支持逻辑操作符

# 高级用法 [[  ]] 和 ((  ))
var="fuck.txt"
# 支持模式匹配
if [[ $var == *.txt ]]; then
	echo "done"
fi
# 正则表达式
#
# 算数比较(())
# 专门为数值比较设计：(( a > b ))
# 支持更复杂的算术表达式
## 常见错误与调试技巧
## 缺少空格：[ "$a"="$b" ] 是错误的，正确是 [ "$a" = "$b" ]
##未引用的变量：[ -f $file ] 应该为 [ -f "$file" ]
## 混淆字符串和数值比较：使用 = 比较字符串，-eq 比较数值
