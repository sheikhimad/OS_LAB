while true; do
echo "========MENU========"
echo "1. Check a file"
echo "2. List files"
echo "3. Display current directory"
echo "4. Exit"
read -r -p "Enter your choice: " c
case "$c" in 
1) read -r -p "Enter filename: " file
if [ -e "$file" ]; then
echo "File or directory exists"
else
echo "File or directory does not exist"

fi
;;
2) ls -l ;;
3) pwd ;;
4) echo "Exiting program..."; break ;;
*) echo "Invalid choice" ;;
esac
done
exit 0

