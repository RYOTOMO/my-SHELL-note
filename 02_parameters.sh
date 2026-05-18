#! /bin/zsh

## 传递参数

echo $0
echo $1
echo $2
echo $3
echo $4
echo $5

echo $#
echo $*
echo $@
echo $$
echo $!
echo $-
echo $?

echo "+=+=+=+=+"
for i in "$*"; do
		echo $i
		echo "once"
done

echo "+=+=+=+=+"
for i in "$@"; do
		echo $i
		echo "once"
done
