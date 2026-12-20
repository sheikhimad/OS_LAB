read -r -p "Enter an integer: " num
if [[ ! $num =~ ^[+-]?[0-9]+$ ]]; then
echo "Invalid Integer"
exit 1
fi

if [ "$num" -gt 0 ]; then 
echo "$num is positive"
elif [ "$num" -lt 0 ]; then
echo "$num is negative" 
else 
echo "$num is zero" 
fi

echo "Numbers from 1 to 5"
for i in 1 2 3 4 5; do
echo "$i"
done

echo "countdown 5 to 1"
count=5
while [ "$count" -ge 1 ]; do
echo "$count"
count=$((count-1))
done

