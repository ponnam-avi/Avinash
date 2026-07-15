#!/bin/bash
#

inputFilePath=$1

setMinSizeToOne(){
	echo "set-min-size-to-one"
	echo $1
	aws autoscaling update-auto-scaling-group --auto-scaling-group-name $1 --min-size 1
}

exitStandby(){
	echo "exit-standby"
	echo ${instances[0]}
	echo $1
	aws autoscaling exit-standby --instance-ids ${instances[0]} --auto-scaling-group-name $1
}

function waitForInServiceStatus(){
	status=$(aws autoscaling describe-scaling-activities --auto-scaling-group-name $1 --query "Activities[0].StatusCode" | sed 's#"##g')
	if [[ "$status" == "Successful" ]]; then
		echo "Instance status changed to InService successfully"
	else
		echo "Instance InService status is: $status"
		echo "Waiting for 30 seconds for next verification"
		sleep 30
		waitForInServiceStatus $1
	fi
}

fetchInstanceList(){
	instances=( $(aws autoscaling describe-auto-scaling-instances --region us-east-1 --output text --query "AutoScalingInstances[?AutoScalingGroupName=='$1'].InstanceId") )
	declare -p instances
	echo ${instances[@]}
}

while IFS= read -r asgname
do
	echo "Working on ASG = $asgname"
	fetchInstanceList $asgname

	if [ ${#instances[@]} -eq 1 ]; then
        	echo "Instance count is 1. So, Proceeding further with AEM Backup activity"
			echo "Working on ${instances[0]}"
    else
            echo "ASG is not stable because instance count in ASG $asgname is ${#instances[@]}. So, aborting the action"
			exit -1
	fi

	
	exitStandby $asgname
	StartTime=$(date +%Y%m%d%H%m%s)
	waitForInServiceStatus $asgname
	CompletionTime=$(date +%Y%m%d%H%m%s)
    totalTime=$(($CompletionTime-$StartTime))
    echo "Instance entered to InService Successfully and it took $totalTime SECONDS"
	setMinSizeToOne $asgname

done < "$inputFilePath"