#!/bin/zsh
varible_name="fuckyou"
echo $varible_name
echo ${varible_name} #{}随意
new_number=5
echo $new_number


#readonly 只读变量
myUrl="https://www.google.com"
readonly myUrl
echo $myUrl


# declare 声明变量type
declare -i my_integer=43

# 数组变量
my_arr=(1 2 3 4 5)
# 关联数组
declare -A associative_arr
associative_arr["name"]="John"
associative_arr["age"]=30

echo $PATH

# 引号'' ""
# ''里任何字符原样输出，""里能够转义和使用变量
name="fucker"
str="hello $name"
echo -e $str

# get str length
strlen="abcd"
echo ${#strlen} #4

# 子字符串提取
string4sub="i wanna fuck u"
echo ${string4sub:1:4} # wan
echo `expr index "$string4sub" au`
# 反引号将命令结果替换内部的命令。expr为expression，表达式求值
echo `expr 10 + 10`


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

