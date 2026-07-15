#!/bin/bash

inputFileName=$1
timestamp=$(date +%Y%d%m%H%M%S)
for asgName in $(cat $inputFileName)
do
    AMIName=$(echo $asgName | rev | cut -d '-' -f2- | rev)-$timestamp
    echo "AMI will be created with name $AMIName"
    instanceId=$(aws autoscaling describe-auto-scaling-instances --query "AutoScalingInstances[?AutoScalingGroupName=='$asgName'].InstanceId | [0]" | sed 's/"//g')
    echo "AMI will be created for $instanceId"
    amiCreationStartTime=$(date +%Y%m%d%H%m%s)
    imageId=$(aws ec2 create-image --instance-id $instanceId --name ${AMIName} --description "AEM AMI" --no-reboot --query "ImageId" | sed 's#"##g')
    echo "Image ID will be $imageId"
    aws ec2 wait image-available --image-ids $imageId
    amiCreationCompletionTime=$(date +%Y%m%d%H%m%s)
    totalAMICreationTime=$(($amiCreationCompletionTime-$amiCreationStartTime))
    echo "AMI creation is Successful and it took $totalAMICreationTime SECONDS"
done