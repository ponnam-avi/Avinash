#!/bin/bash

function waitForStandbyStatus(){
	status=$(aws autoscaling describe-scaling-activities --auto-scaling-group-name $1 --query "Activities[0].StatusCode" | sed 's#"##g')
	if [[ "$status" == "Successful" ]]; then
		echo "Instance status changed to Standby successfully"
	else
		echo "Instance standby status is: $status"
		echo "Waiting for 30 seconds for next verification"
		sleep 30
		waitForStandbyStatus $1
	fi
}


inputFilePath=$1
while IFS= read -r line
do
	echo "Working on $line"
	instances=( $(aws autoscaling describe-auto-scaling-instances --region us-east-1 --output text --query "AutoScalingInstances[?AutoScalingGroupName=='$line'].InstanceId") )
	declare -p instances
	echo ${instances[0]}

	if [ ${#instances[@]} -eq 1 ]; then
        	echo "Instance count is 1. So, Proceeding further with AEM Backup activity"
       	else
            echo "Instance count is not equal to 1. So, aborting the backup activity"
			exit -1
	fi

	aws autoscaling update-auto-scaling-group --auto-scaling-group-name $line --min-size 0
	echo "Waiting for 2 Minutes for the ASG update"
	sleep 120
	aws autoscaling enter-standby --instance-ids ${instances[0]} --auto-scaling-group-name $line --should-decrement-desired-capacity
	StartTime=$(date +%Y%m%d%H%m%s)
	waitForStandbyStatus $line
	CompletionTime=$(date +%Y%m%d%H%m%s)
    totalTime=$(($CompletionTime-$StartTime))
    echo "Instance entered to Standby Successfully and it took $totalTime SECONDS"
done < "$inputFilePath"