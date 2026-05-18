#! /bin/bash

# 运算符种类
# ==============================
# 1. 算数
# 2. 关系
# 3. 布尔
# 4. 字符串运算
# 5. 文件测试运算符

# expr & $(())
# 算数运算
val=`expr 2 + 2`
echo "val=${val}"
a=10
b=20
echo "== 相等 比较两边 返回true/false $[$a == $b]" # 返回0
echo "== 相等 比较两边 返回true/false $[$a != $b]" # 返回1
# 乘法*需要转义：\*
echo "a*b=`expr $a \* $b`" # a*b=200

# 关系
# -eq
# -ne
# -gt
# -lt
# -ge
# -le


# 布尔
# ! 非
# -o "or"或
# -a "and" 与

# 逻辑
# && 逻辑AND
# || 逻辑OR

if [[ $a -lt 100 && $b -gt 100 ]]
then
	echo "返回true"
else
	echo "返回false"#######
fi

if [[ $a -lt 100 || $b -gt 100 ]]
then
	echo "返回true"###########
else
	echo "返回false"
fi

# 文件，检测file的可读 可写 执行 目录等要素


# 自增自减
# let
num=5
let num++
echo $num
let num--
echo $num

# $(())
num=$((num + 1))
echo $num
num=$((num - 1))
echo $num

# expr
num=$(expr $num + 1)
echo $num
num=$(expr $num - 1)
echo $num

# (())
((num++))
echo $num
((num--))
echo $num

