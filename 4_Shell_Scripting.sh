x="Imaad"
y=10
echo "Hellp $x"
read -r -p "Enter your department: " dept
echo "Okay, You are from department of $dept"
read -r -p "Enter your city: " z
echo "So, You are from $z "
echo "Your shell script name is $0"
echo "First agrument: ${1:-}"
echo "Second argument: ${2:-}"
echo "Number of arguments: $#"
printf 'Argument: %s\n' "$@"
echo 
echo "Your biodata summarized:"
echo "Your name: $x"
echo "Your Roll no: $y"
echo "Your dept: $dept"
echo "Your city: $z"
echo "Your entered arguments: $*"


