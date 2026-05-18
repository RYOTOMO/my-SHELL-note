# 流程控制 Control Flow

### if else 语句

```bash
num=0
if [ $num == 0 ]
then
	echo "$num = 0"
	# 输出：0 = 0
	echo "-"
	# 输出：-
	echo "="
	# 输出：=
fi

if [ $(ps -ef | grep -c "ssh") -gt 1 ]; then echo "true"; fi
# 输出：true

num=1
if [ $num != 0 ]
then
	echo "$num != 0"
	# 输出：1 != 0
elif [ $num == 1 ]
then
	echo "$num = 1"
else
	echo "fuck"
fi
```

### for 循环

```bash
for i in 1 2 3 4
do
	echo "i = $i"
	# 输出：i = 1 / i = 2 / i = 3 / i = 4
done

for str in this is a string
do
	echo "$str"
	# 输出：this / is / a / string
done
```

### while 循环

```bash
int=1
while (( $int <= 5 ))
do
	echo $int
	# 输出：1 / 2 / 3 / 4 / 5
	let "int++"
done
```

### 键盘事件读取

```bash
echo 'ctrl+D 退出'
echo -n 'your like website'
while read FILM
do
	echo "$FILM is good"
done
```

### until 循环

```bash
until condition
do
	command
done

a=0
until [ ! $a -lt 10 ]
do
	echo $a
	# 输出：0 / 1 / 2 / 3 / 4 / 5 / 6 / 7 / 8 / 9
	let "a++"
done
# []中为false时执行do，true时done
```

### case esac 语句

```bash
echo "input 1~4"
echo "your input is:"
read aNum
case $aNum in
	1) echo "1 was chosen"
	;;
2)
	echo "2 was chosen"
	;;
3)
	echo "3 was chosen"
	;;
4)
	echo "4 was chosen"
	;;
*)
	echo "out of 1~4"
	;;
esac
```

### 跳出循环

```bash
# 跳出单个循环 break
# 跳出单个循环 continue
```

# 总结

- `if [ ]; then ... elif ... else ... fi` 是条件分支的基本结构，`; then` 可与 `if` 写在同一行。
- `for var in list; do ... done` 遍历列表，`while` 在条件为真时循环，`until` 在条件为假时循环，两者互补。
- `case var in pattern) ... ;; esac` 类似其他语言的 switch-case，支持多模式匹配。
- `break` 终止整个循环，`continue` 跳过本次迭代；`read` 用于从标准输入读取用户输入。
- `(( ))` 用于算术条件判断，`[ ]` 用于通用条件判断，注意括号内侧必须留空格。
