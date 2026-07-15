The purpose of these scripts is to take backup of ASG instances by putting the instances to **standby** and then putting back the instances to **inservice** post backup

# Script 1: `aem-backup-ami-creation.sh`
This is a wrapper script which calls the subsequent scripts in a specified order. It does the following:
1. Put the ASG instance in *Stand-by* mode
2. Create AMI from the instance
3. Put back the ASG instance to *in-service* mode

> It takes one input file with list of ASG names

Sample input file with filename `asgnames.txt`
```
ASG1
ASG2
```
Command to execute the script: `sh aem-backup-ami-creation.sh asgnames.txt`

# Script 2: `put-instances-to-standby.sh`
This script puts the ASG instance to *standby* mode. The condition to execute this script is that the ASG should have only 1 instance.

> There is no need to execute this script as it executes as part of first script. If you need to execute this script alone, use below command.

`sh put-instances-to-standby.sh asgnames.txt`

# Script 3: `create-ami-from-instance.sh`
This script creates the AMI for the ASG instance.

> There is no need to execute this script as it executes as part of first script. If you need to execute this script alone, use below command.

`sh create-ami-from-instance.sh asgnames.txt`

# Script 4: `put-instances-to-inservice.sh`
This script puts the ASG instance to *inservice* mode. The condition to execute this script is that the ASG should have only 1 instance.

> There is no need to execute this script as it executes as part of first script. If you need to execute this script alone, use below command.

`sh put-instances-to-inservice.sh asgnames.txt`


Along with above scripts, we can also put an AMI lifecycle policy to delete the older AMIs based on pattern / tags.

Follow this link to create such [lifecycle policy](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ami-policy.html).