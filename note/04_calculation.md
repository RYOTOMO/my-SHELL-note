# 运算符 Operators

### 算数运算 expr & $(())

```bash
#! /bin/bash

val=`expr 2 + 2`
echo "val=${val}"
# 输出：val=4
a=10
b=20
echo "== 相等 比较两边 返回true/false $[$a == $b]"
# 输出：== 相等 比较两边 返回true/false 0
echo "== 相等 比较两边 返回true/false $[$a != $b]"
# 输出：== 相等 比较两边 返回true/false 1

# 乘法*需要转义：\*
echo "a*b=`expr $a \* $b`"
# 输出：a*b=200
```

### 关系运算符

```bash
# -eq 等于
# -ne 不等于
# -gt 大于
# -lt 小于
# -ge 大于等于
# -le 小于等于
```

### 布尔与逻辑运算符

```bash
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
	# 输出：返回false#######
fi

if [[ $a -lt 100 || $b -gt 100 ]]
then
	echo "返回true"###########
	# 输出：返回true###########
else
	echo "返回false"
fi
```

### 自增自减

```bash
# let
num=5
let num++
echo $num
# 输出：6
let num--
echo $num
# 输出：5

# $(())
num=$((num + 1))
echo $num
# 输出：6
num=$((num - 1))
echo $num
# 输出：5

# expr
num=$(expr $num + 1)
echo $num
# 输出：6
num=$(expr $num - 1)
echo $num
# 输出：5

# (())
((num++))
echo $num
# 输出：6
((num--))
echo $num
# 输出：5
```

### 文件测试运算符

```bash
# 检测文件的可读、可写、执行、目录等属性
# -r file 可读
# -w file 可写
# -x file 可执行
# -d file 是目录
# -f file 是普通文件
# -e file 存在
# -s file 大小非零
```

# 总结

- 算术运算：`expr`（需转义 `*`）、`$[]`、`$(())`、`let` 四种写法，推荐 `$(())` 和 `let`。
- 关系运算符用 `-eq -ne -gt -lt -ge -le`，布尔用 `! -a -o`，逻辑用 `&& ||`。
- `[[ ]]` 比 `[ ]` 更安全，支持 `&& ||` 和正则，字符串比较时不易出错。
- 自增自减：`let num++`、`((num++))` 最简洁；`num=$((num + 1))` 适合赋值场景。
- 文件测试：`-e` 存在、`-d` 目录、`-f` 普通文件、`-rwx` 读写执行权限。
