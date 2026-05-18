# 输出命令 Echo

### 基本输出

```bash
#! /bin/bash
echo "hello world"
# 输出：hello world
name=myname
echo "hello,$name"
# 输出：hello,myname
```

### -n 选项：不换行输出

```bash
echo -n "loading..."
# 输出：loading...（无换行）
echo "done"
# 输出：done
```

### -e 启用转义字符解释

```bash
echo "1st\n2nd"
# 输出：1st\n2nd（原样输出，不转义）
echo -e "1st\n2nd"
# 输出：
# 1st
# 2nd
```

### 重定向用法

```bash
# echo "This will be saved to file" > output.txt
# echo "Additional line" >> output.txt
```

### 命令替换输出结果

```bash
echo "Today is $(date)}"
# 输出：Today is Sun May 17 05:08:13 PM CST 2026}
```

# 总结

- `echo` 默认输出后换行；`-n` 取消换行，`-e` 解释 `\n \t` 等转义序列。
- 变量展开在双引号内生效，引用变量时建议始终用 `"$var"` 防止空格拆分和通配符扩展。
- `>` 覆盖写入文件，`>>` 追加写入；配合 `echo` 可快速生成配置文件或日志。
- 命令替换用 `$(date)` 比反引号 `` `date` `` 更推荐，可读性好且支持嵌套。
