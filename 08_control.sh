#! /bin/bash


# 首先shell的流程控制不能为空
# if else
num=0
if [ $num == 0 ]
then
	echo "$num = 0"
	echo "-"
	echo "="
fi

if [ $(ps -ef | grep -c "ssh") -gt 1 ]; then echo "true"; fi

num=1

if [ $num != 0 ]
then
	echo "$num != 0"
elif [ $num == 1 ]
then
	echo "$num = 1"
else
	echo "fuck"
fi

# [] 中大于小于用 -gt -lt (()) 可以直接用> <

# for 循环

for i in 1 2 3 4
do
	echo "i = $i"
done

for str in this is a string
do
	echo "$str"
done

# while 语句
int=1
while (( $int <= 5 ))
do
	echo $int
	let "int++"
done
# 键盘事件
echo 'ctrl+D 退出'
echo -n 'your like website'
while read FILM
do
	echo "$FILM is good"
done

# until 循环
until condition
do
	command
done

a=0
until [ ! $a -lt 10 ]
do
	echo $a
	let "a++"
done
# []中为false时执行do，true时done

# case esac语句 与其他语言的switch case 相似
# example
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

# 跳出循环 break
# 跳出单个循环 continue


