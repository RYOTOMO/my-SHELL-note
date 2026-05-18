# 数组 Array

### 索引数组

```bash
#!/bin/bash

my_array=("a" "b" "c" "d")
echo "第一个元素为${my_array[0]}"
# 输出：第一个元素为a
echo "第二个元素为${my_array[1]}"
# 输出：第二个元素为b
echo "第三个元素为${my_array[2]}"
# 输出：第三个元素为c
echo "第四个元素为${my_array[3]}"
# 输出：第四个元素为d
```

### 关联数组

```bash
declare -A assosiate_arry
declare -A sites
sites["google"]="www.google.com"
sites["bing"]="cn.bing.com"
sites["taobao"]="www.taobao.com"
echo ${sites["bing"]}
# 输出：cn.bing.com
```

### 获取数组所有元素和键

```bash
# 获取数组所有元素，用 @ 或 *
echo "all value my_array:${my_array[@]}"
# 输出：all value my_array:a b c d
echo "all value sites:${sites[@]}"
# 输出：all value sites:www.google.com cn.bing.com www.taobao.com

# "!" 可以获取所有的键：
echo "all keys my_array:${!my_array[@]}"
# 输出：all keys my_array:0 1 2 3
echo "all keys sites:${!sites[@]}"
# 输出：all keys sites:google bing taobao
```

# 总结

- 索引数组：`arr=(a b c)`，通过 `${arr[0]}` 访问元素，`${arr[@]}` 遍历全部。
- 关联数组：必须先 `declare -A`，再用字符串作为下标：`arr["key"]=value`。
- `${!arr[@]}` 获取所有键（key），`${#arr[@]}` 获取元素个数。
- `@` 与 `*` 在数组中区别同参数：加引号时 `@` 保持各项独立，`*` 拼成单字符串。
