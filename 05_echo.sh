#! /bin/bash
echo "hello world"
name=myname
echo "hello,$name"
#-n 选项：不换行输出
echo -n "loading..."
echo "done"
#-e 启用转义字符解释
echo "1st\n2nd"
echo -e "1st\n2nd"

# 高级用法 重定向
# echo "This will be saved to file" > output.txt
# echo "Additional line" >> output.txt

# 彩色输出
# 颜色代码。。


# 命令替换输出结果
echo "Today is $(date)}"
