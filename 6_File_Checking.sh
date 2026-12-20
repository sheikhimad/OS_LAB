echo "File Checking Utility"
while true; do
read -r -p "Enter a  filename (or exit): " file || break
if [ "$file" = exit ]; then
echo "Exiting program"
break
fi

if [ -e "$file" ]; then
echo "File or directory exists"
if [ -f "$file" ]; then
echo "it is a reggular file"
elif [ -d "$file" ]; then
echo "It is a directory"
fi

if [ -r "$file" ]; then echo "Readable"; else echo "Not readable"; fi
if [ -w "$file" ]; then echo "writable"; else echo "Not writable"; fi
else 
echo "File or directory doesnt exist"
fi
done




