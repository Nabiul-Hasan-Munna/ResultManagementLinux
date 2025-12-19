#!/bin/bash



pass_counter=0
fail_counter=0

student_Result_Management() {

	local sid=$1
	local m1=$2
	local m2=$3
	local m3=$4

        local total=$((m1 + m2 + m3))
	local percentage=$((total / 3))
	local grade=""


	if [ $percentage -ge 80 ]; then
		grade="A+"
	elif [ $percentage -ge 70 ]; then
		grade="A"
	elif [ $percentage -ge 60 ]; then
		grade="B"
	elif [ $percentage -ge 50 ]; then
		grade="C"
	elif [ $percentage -ge 40 ]; then
		grade="D"
	else
		grade="F"
	fi

	if [ $percentage -ge 40 ]; then
		((pass_counter++))
		local status="Passed"

	else
		((fail_counter++))
		local status="Failed"

	fi

	echo -e "\t\t--------------------\t\t"
	echo -e "\t\tStudent Id: $id"
	echo -e "\t\tPercentage: $percentage"
	echo -e "\t\tTotal Marks: $total"
	echo -e "\t\tGrade: $grade"
	echo -e "\t\tStatus: $status"

}

while true; do
	echo "--Student Entry Management --"
	read -p "Enter Student Id: (q to finish): " id
	if [[ "$id" == "q" ]]; then break; fi

	read -p "Enter Marks for three Subjects (Seperate by space): " m1 m2 m3

	student_Result_Management "$id" "$m1" "$m2" "$m3"
	echo "----------------------------------"
done





echo
echo
echo -e "\t\t----------------------\t\t"

echo -e "\t\tSTUDENT RESULT SUMMARY\t\t"

echo -e "\t\t-----------------------\t\t\n"

echo "Total Pass/Fail History: "
echo -e "Pass-- $pass_counter,\n Fail: $fail_counter"
