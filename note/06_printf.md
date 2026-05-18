# 格式化输出 Printf

### 基本语法

```bash
printf format-string [arguments]
# 输出：format-string（printf 默认不带换行，下一条 echo 会紧跟在同一行）
# 参数	format-string:普通字符与格式说明字符，参考C语言
# 		arguments: 与格式说明符对应的变量或值
```

### 格式说明符

| 说明符 | 含义 | 示例 |
|--------|------|------|
| `%d` | 有符号十进制整数 | `printf "%d" 10` → `10` |
| `%s` | 字符串 | `printf "%s" "hi"` → `hi` |
| `%f` | 浮点数 | `printf "%f" 3.14` → `3.140000` |
| `%c` | 单个字符 | `printf "%c" "A"` → `A` |
| `%x` / `%X` | 无符号十六进制 | `printf "%x" 255` → `ff` |
| `%o` | 无符号八进制 | `printf "%o" 8` → `10` |
| `%e` / `%E` | 科学计数法 | `printf "%e" 1234` → `1.234000e+03` |
| `%%` | 输出百分号本身 | `printf "%%"` → `%` |

### 基本用法示例

```bash
val=$(( 1 + 1 ))
echo $val
# 输出：2
printf "hi,%d\n" $val
# 输出：hi,2

name="kumori"
printf "hello! %s\n" "$name"
# 输出：hello! kumori
```

### 格式化控制

```bash
printf "|%10s|\n|%-10s|\n" "right" "left"
# 输出：
# |     right|
# |left      |
printf "Year: %04d\n" 23
# 输出：Year: 0023
printf "Pi: %.2f\n" 3.1415926
# 输出：Pi: 3.14
```

### 多参数处理

```bash
printf "%-10s %4d %8.2f\n" "Apple" 5 2.5 "Orange" 3 1.75
# 输出：
# Apple         5     2.50
# Orange        3     1.75
```

### 表格实现

```bash
# 表头
printf "%-15s %10s %10s %10s\n" "Item" "num" "price" "total"
printf "%-15s %10s %10s %10s\n" "==============" "===============" "==============" "==============="
#数据
printf "%-15s %10d %10.2f %10.2f\n" "Notebook" 3 2.5 7.5
printf "%-15s %10d %10.2f %10.2f\n" "Pen" 5 1.2 6
printf "%-15s %10d %10.2f %10.2f\n" "Eraser" 2 0.5 1.0
# total
printf "%-15s %10s %10s %10f\n" "" "" "Total" 14.5
# 输出：
# Item                   num      price      total
# ==========================================================
# Notebook                 3       2.50       7.50
# Pen                      5       1.20       6.00
# Eraser                   2       0.50       1.00
#                                 Total  14.500000
```

### 进度条实现

```bash
for i in {1..20}; do
	printf "\rProgress:[%-20s] %d%%" $(printf "%${i}s" | tr '' '#') $((i*5))
	sleep 0.1
done
printf "\n"
# 输出：动态刷新在同一行，最终显示 Progress:[####################] 100%
```

# 总结

- `printf` 是 `echo` 的增强版，支持 C 语言风格的格式控制，默认不自动换行。
- 常用格式符：`%d` 整数、`%s` 字符串、`%f` 浮点数；`%10s` 右对齐、`%-10s` 左对齐、`%.2f` 精度控制、`%04d` 前导补零。
- 多参数时 `printf` 会自动循环套用格式字符串，适合批量输出对齐表格。
- 配合 `\r` 可实现单行动态刷新，常用于进度条和实时状态显示。
