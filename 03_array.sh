#!/bin/bash

# 数组
#
my_array=("a" "b" "c" "d")
echo "第一个元素为${my_array[0]}"
echo "第二个元素为${my_array[1]}"
echo "第三个元素为${my_array[2]}"
echo "第四个元素为${my_array[3]}"

# 关联数组
#
declare -A assosiate_arry
declare -A sites
sites["google"]="www.google.com"
sites["bing"]="cn.bing.com"
sites["taobao"]="www.taobao.com"
echo ${sites["bing"]}

# 获取数组所有元素，用@ *
echo "all value my_array:${my_array[@]}"
echo "all value sites:${sites[@]}"
# "!" 可以获取所有的键：
echo "all keys my_array:${!my_array[@]}"
echo "all keys sites:${!sites[@]}"



