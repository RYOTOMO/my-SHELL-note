# 参数 Parameters

### 传递参数

```bash
#! /bin/zsh

echo $0
# 输出：02_parameters.sh
echo $1
# 输出：a
echo $2
# 输出：b
echo $3
# 输出：c
echo $4
# 输出：d
echo $5
# 输出：e

echo $#
# 输出：5
echo $*
# 输出：a b c d e
echo $@
# 输出：a b c d e
echo $$
# 输出：125785
echo $!
# 输出：（空，无后台进程）
echo $-
# 输出：hB
echo $?
# 输出：0
```

### $* 与 $@ 循环对比

```bash
echo "+=+=+=+=+"
for i in "$*"; do
	echo $i
	# 输出：a b c d e
	echo "once"
	# 输出：once
done

echo "+=+=+=+=+"
for i in "$@"; do
	echo $i
	# 输出：a / b / c / d / e（分五次输出）
	echo "once"
	# 输出：once（分五次输出）
done
```

# 总结

- 位置参数 `$1~$9` 接收传入值，`$0` 是当前脚本名。
- `$#` 统计参数个数；`$$` 当前进程 PID；`$?` 上条命令退出码（0 为成功）。
- `$*` 将所有参数拼接成一个字符串，`$@` 保持参数列表的独立项；加双引号时差异最明显。
- `$!` 取最后后台进程 PID，`$-` 显示当前 Shell 选项标志。
