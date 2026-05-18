# 变量 Variables

### 变量声明与使用

```bash
#!/bin/zsh
varible_name="fuckyou"
echo $varible_name
# 输出：fuckyou
echo ${varible_name} #{}随意
# 输出：fuckyou
new_number=5
echo $new_number
# 输出：5
```

### readonly 只读变量

```bash
myUrl="https://www.google.com"
readonly myUrl
echo $myUrl
# 输出：https://www.google.com
```

### declare 声明变量类型

```bash
declare -i my_integer=43
```

### 数组变量与关联数组

```bash
my_arr=(1 2 3 4 5)

declare -A associative_arr
associative_arr["name"]="John"
associative_arr["age"]=30

echo $PATH
# 输出：/home/tomorrow/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/bin:/var/lib/flatpak/exports/bin:/usr/lib/jvm/default/bin:/usr/bin/site_perl:/usr/bin/vendor_perl:/usr/bin/core_perl
```

### 引号 '' 与 ""

```bash
# ''里任何字符原样输出，""里能够转义和使用变量
name="fucker"
str="hello $name"
echo -e $str
# 输出：hello fucker
```

### 获取字符串长度

```bash
strlen="abcd"
echo ${#strlen}
# 输出：4
```

### 子字符串提取

```bash
string4sub="i wanna fuck u"
echo ${string4sub:1:4}
# 输出：wan
echo `expr index "$string4sub" au`
# 输出：4
# 反引号将命令结果替换内部的命令。expr为expression，表达式求值
echo `expr 10 + 10`
# 输出：20
```

### 数组练习

```bash
a_array=(
	1
	2
	3
	4
)
declare -A b_array
b_array[0]=1
b_array[1]=2
b_array[2]=3
echo ${b_array[@]}
# 输出：3 2 1
```

# 总结

- 变量赋值 `name=value`，使用时加 `$`：`$name` 或 `${name}`，后者支持切片等高级操作。
- `readonly` 声明后不可修改；`declare -i` 声明整数类型，`declare -A` 声明关联数组。
- 单引号 `''` 原样输出，双引号 `""` 支持变量展开和转义。
- 字符串操作：`${#str}` 取长度，`${str:start:length}` 切片，`expr index` 查找字符位置。
- 命令替换用反引号 `` `cmd` `` 或 `$(cmd)`，后者可读性更好、支持嵌套。
