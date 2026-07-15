# AEM Infrastructure - Sandbox Environment
## Table of Contents
- [Overview](#overview)
- [Getting Started](#getting-started)
- [Initial Setup Activities](#initial-setup-activities)
  - [Run Initial Terraform](#run-initial-terraform)
  - [Configure AEM Publisher Generic Instance](#configure-aem-publisher-generic-instance)
  - [Create AEM Publisher Base Image AMI](#create-aem-publisher-base-image-ami)
- [Build AEM Infrastructure](#build-aem-infrastructure)
  - [Update Terraform with AEM Publisher Base Image AMI](#update-terraform-with-aem-publisher-base-image-ami)
  - [Update SSO Roles for SSH Access to AEM Instances](#update-sso-roles-for-ssh-access-to-aem-instances)
  - [Upload AEM packages to s3](#upload-aem-packages-to-s3)
  - [Add AEM license to Secrets Manager](#add-aem-license-to-secrets-manager)
  - [Run Terraform To Build Infrastructure](#run-terraform-to-build-infrastructure)
  - [Create AEM Publisher Image Post AEM Install](#create-aem-publisher-image-post-aem-install)
- [Create Final AMI](#create-final-ami)
  - [Create AEM Publisher AMI Post Content Load](#create-aem-publisher-ami-post-content-load)
- [Additional Reference](#additional-reference)
---

## Overview
This is the Premium brand AEM Infrastructure-as-Code Terraform project to create the AEM infrastructure in AWS. In order to build the AEM infrastructure, several setup activies must be completed in each environment, which are outlined below.

---

## Getting Started
In order to build the AEM Infrastructure, we must first create the AEM Publisher base image AMI which is specific to each project/environment. This will be used by Terraform to build the AEM Publisher base image used to install and configure AEM. The following high-level activities explain the steps to build the entire AEM infrastructure:
1.  [Initial Setup Activities](#initial-setup-activities)
2.  [Build AEM Infrastructure](#build-aem-infrastructure)
3.  [Create AEM Publisher AMI Post AEM Install](#create-aem-publisher-ami-post-aem-install)

## Initial Setup Activities
The AEM installer has a dependency on the s3 bucket for static content before we can install AEM and create the project/environment specific AEM Pubisher AMI. Therefore we must perform an initial run of Terraform to create these resources.

Perform the following pre-setup activities to create the project/environment specific AEM Pubisher AMI.
1.	[Run Initial Terraform to Create Resources](#run-initial-terraform)
2.	[Create AEM Publisher Base Image AMI](#create-aem-publisher-base-image-ami)]
3.	[Clean up Initial AWS Resources](#clean-up-initial-aws-resources)

## Run Initial Terraform
The s3 bucket for static content needs to be created along with the folder to store the AEM packages used during the AEM install to build the AEM Publisher Base Image AMI. Note, the initial run of the Terraform project will need to be invoked manually via Terraform Cloud console. After Terraform creates the resources from the initial run, we will need to clean up all the AEM instances since they are in an incomplete state, create an ec2 instance from the generic AEM Publisher AMI and install AEM. The AEM service pack and hot fix are stored on the image

### Steps to Complete for Initial Terraform Run:
1. Create AWS Key Pair as defined in locals.tf - "keypair_name"
2. Set local variables in locals.tf to appropriate values for project
    - For the initial run, set the following variables to the AMI ID from local.aem_base_image_ami.publisher
      - local.aem_author_publisher.autoscale_config.ami
      - local.aem_www_publisher.autoscale_config.ami
3. Trigger manual run of Terraform from Terraform Cloud project workspace
4. Terminate all AEM instances created by initial Terraform run
5. Launch ec2 instance from AEM - "CentOS AEM Publisher Generic Base Image v1"
    - Set instance name - "AEM Publisher Base Image WIP" 
    - Set instance type (as defined in locals.tf - "instance_type" for publisher)
    - Set the keypair name (as defined in locals.tf - "keypair_name")
    - Set the subnet (e.g. "App Subnet 1a")
    - Set the security group (e.g. "nrg-aem-app-sandbox")
    - Set the instance IAM profile - "AEM Instance Profile" ([Screenshot](./images/launch-instance-aem-generic-publisher-4.png 'Screenshot'))


## Configure AEM Publisher Generic Instance
Now that the AEM Generic Publisher instance is created, we need to SSH to the instance and install AEM for the Author and Publisher. The AEM Publisher Base Image will have both AEM configurations installed and Terraform will determine which install to use based on the AEM instance type ("author" | "www").

### Steps to Install AEM for Author:
1. SSH to ec2 instance using AWS Key Pair created in step above and log in as "centos" user
2. Sudo to the aem user
([Screenshot](./images/aem-publisher-sudo-aem.png 'Screenshot'))
    > `sudo su - aem`
3. Change directory to the AEM author install directory (/opt/aem/aem-author)
    > `cd /opt/aem/aem-author`
4. Unpack AEM jar
    > `java -jar cq-quickstart-6.5.0.jar -unpack`
5. Copy the AEM license file (license.properties) to the AEM author install directory (/opt/aem/aem-author)
6. Change directory to the crx-quickstart directory
    > `cd crx-quickstart`
7. Copy the s3 install package to the crx-quickstart directory
    > `cp /opt/software/aem/s3_install.tgz .`
8. Extract the s3 install package which creates the install folder in crx-quickstart director with the s3 install package
    > `tar xvfz s3_install.tgz`
9. Edit the s3 Datastore Config file to set the "s3Bucket" key/value with the s3 bucket created in the intial Terraform run above for the static assets
    > `vi install/org.apache.jackrabbit.oak.plugins.blob.datastore.S3DataStore.config`
    
    For example:
    ```config
    s3Bucket="awu1-s3-sandbox-nrg-aem-static-assets"
    ```
10. Remove the s3 install package from the crx-quickstart directory
    > `rm s3_install.tgz`
11. Change directory to the AEM author install directory (/opt/aem/aem-author)
    > `cd /opt/aem/aem-author`

    or

    > `cd ..`
12. Start AEM jar to install and configure AEM and set the admin username & password (admin:admin)

    Note: Sandbox environment should have sample content enabled.

    Sandbox Environment:

    > `java -jar cq-quickstart-6.5.0.jar -r crx3tar-nofds`

    Stage & Prod Environments:

    > `java -jar cq-quickstart-6.5.0.jar -r crx3tar-nofds,nosamplecontent`

13. Pause the AEM java process and set the process to the backgound in order to keep the process running while the service pack and hotfix are installed. (Note: It can take upwards of 10-15 minutes for AEM to startup initially)
    >`Ctlr+Z`

    then

    >`bg %1`
14. Change directory to the AEM software folder (/opt/software/aem)
    > `cd /opt/software/aem`
15. Upload the AEM Service Pack
    > `curl -u admin:admin -F cmd=upload -F force=true -F package=@aem-service-pkg-6.5.12.0.zip http://localhost:4502/crx/packmgr/service/.json`
16. Check the logs to verify AEM Service Pack is uploaded or check AEM Package Manager
    > `tail -f /opt/aem/aem-author/crx-quickstart/logs/*`

    or

    > http://localhost:4502/crx/packmgr/index.jsp
17. Install the AEM Service Pack
    > `curl -u admin:admin -F cmd=install http://localhost:4502/crx/packmgr/service/.json/etc/packages/adobe/cq650/servicepack/aem-service-pkg-6.5.12.0.zip`
18. Check the AEM Package Manager to verify AEM Service pack is installed using a browser and tunneling local port 4502. (Usually takes 20-30 min)
    > Package Manager URL: http://localhost:4502/crx/packmgr/index.jsp
19. Upload the AEM Hotfix
    > `curl -u admin:admin -F cmd=upload -F force=true -F package=@aem-service-pkg-6.5.12.0-NPR-38144-B0002.zip http://localhost:4502/crx/packmgr/service/.json`
20. Check the logs to verify AEM Hotfix is uploaded or check AEM Package Manager
    > `tail -f /opt/aem/aem-author/crx-quickstart/logs/*`

    or

    > http://localhost:4502/crx/packmgr/index.jsp
21. Install the AEM Hotfix
    > `curl -u admin:admin -F cmd=install http://localhost:4502/crx/packmgr/service/.json/etc/packages/adobe/cq650/servicepack/aem-service-pkg-6.5.12.0-NPR-38144-B0002.zip`
22. Check the AEM Package Manager to verify AEM Hotfix is installed
    > Package Manager URL: http://localhost:4502/crx/packmgr/index.jsp
25. Change directory to the AEM author install directory (/opt/aem/aem-author)
    > `cd /opt/aem/aem-author`
26. List active jobs running in background
    > `jobs`
27. Bring the AEM service to the foreground and make it the current active process
    > `fg %1`
28. Stop the AEM service
    > `Ctrl+C`
29. Remove the license.properties file from the AEM author install directory (/opt/aem/aem-author)
    > `rm license.properties`
30. Clear the logs from the crx-quickstart/logs directory
    > `rm crx-quickstart/logs/*`
31. Log off as aem user
    > `exit`

### Steps to Install AEM for Publisher:
1. SSH to ec2 instance using AWS Key Pair created in step above and log in as "centos" user
2. Sudo to the aem user
    > `sudo su - aem`
3. Change directory to the AEM author install directory (/opt/aem/aem-publisher)
    > `cd /opt/aem/aem-publisher`
4. Unpack AEM jar
    > `java -jar cq-quickstart-6.5.0.jar -unpack`
5. Copy the AEM license file (license.properties) to the AEM publisher install directory (/opt/aem/aem-publisher)
6. Change directory to the crx-quickstart directory
    > `cd crx-quickstart`
7. Copy the s3 install package to the crx-quickstart directory
    > `cp /opt/software/aem/s3_install.tgz .`
8. Extract the s3 install package which creates the install folder in crx-quickstart director with the s3 install package
    > `tar xvfz s3_install.tgz`
9. Edit the s3 Datastore Config file to set the "s3Bucket" key/value with the s3 bucket created in the intial Terraform run above for the static assets
    > `vi install/org.apache.jackrabbit.oak.plugins.blob.datastore.S3DataStore.config`
    
    For example:
    ```config
    s3Bucket="awu1-s3-sandbox-nrg-aem-static-assets"
    ```
10. Remove the s3 install package from the crx-quickstart directory
    > `rm s3_install.tgz`
11. Change directory to the AEM publisher install directory (/opt/aem/aem-publisher)
    > `cd /opt/aem/aem-publisher`

    or

    > `cd ..`
12. Start AEM jar to install and configure AEM and set the admin username & password (admin:admin)

    Note: Sandbox environment should have sample content enabled.

    Sandbox Environment:

    > `java -jar cq-quickstart-6.5.0.jar -r publish,crx3tar-nofds -port 4503`

    Stage & Prod Environments:

    > `java -jar cq-quickstart-6.5.0.jar -r publish,crx3tar-nofds,nosamplecontent -port 4503`

13. Pause the AEM java process and set the process to the backgound in order to keep the process running while the service pack and hotfix are installed. (Note: It can take upwards of 10-15 minutes for AEM to startup initially)
    >`Ctlr+Z`

    then

    >`bg %1`
14. Change directory to the AEM software folder (/opt/software/aem)
    > cd /opt/software/aem
15. Upload the AEM Service Pack
    > curl -u admin:admin -F cmd=upload -F force=true -F package=@aem-service-pkg-6.5.12.0.zip http://localhost:4503/crx/packmgr/service/.json
16. Check the logs to verify AEM Service Pack is uploaded or check AEM Package Manager
    > tail -f /opt/aem/aem-author/crx-quickstart/logs/*

    or

    > http://localhost:4503/crx/packmgr/index.jsp
17. Install the AEM Service Pack
    > curl -u admin:admin -F cmd=install http://localhost:4503/crx/packmgr/service/.json/etc/packages/adobe/cq650/servicepack/aem-service-pkg-6.5.12.0.zip
18. Check the AEM Package Manager to verify AEM Service pack is installed using a browser and tunneling local port 4503. (Usually takes 20-30 min)
    > Package Manager URL: http://localhost:4503/crx/packmgr/index.jsp
19. Upload the AEM Hotfix
    > curl -u admin:admin -F cmd=upload -F force=true -F package=@aem-service-pkg-6.5.12.0-NPR-38144-B0002.zip http://localhost:4503/crx/packmgr/service/.json
20. Check the logs to verify AEM Hotfix is uploaded or check AEM Package Manager
    > tail -f /opt/aem/aem-author/crx-quickstart/logs/*

    or

    > http://localhost:4503/crx/packmgr/index.jsp
21. Install the AEM Hotfix
    > curl -u admin:admin -F cmd=install http://localhost:4503/crx/packmgr/service/.json/etc/packages/adobe/cq650/servicepack/aem-service-pkg-6.5.12.0-NPR-38144-B0002.zip
22. Check the AEM Package Manager to verify AEM Hotfix is installed
    > Package Manager URL: http://localhost:4503/crx/packmgr/index.jsp
25. Change directory to the AEM author install directory (/opt/aem/aem-publisher)
    > `cd /opt/aem/aem-publisher`
26. List active jobs running in background
    > `jobs`
27. Bring the AEM service to the foreground and make it the current active process
    > `fg %1`
28. Stop the AEM service
    > `Ctrl+C`
29. Remove the license.properties file from the AEM publisher install directory (/opt/aem/aem-publisher)
    > `rm license.properties`
30. Clear the logs from the crx-quickstart/logs directory
    > rm crx-quickstart/logs/*
31. Log off as aem user
    > `exit`


### Steps to Sysprep AEM Publisher Base Image:
1. SSH to ec2 instance using AWS Key Pair created in step above and log in as "centos" user
2. Sudo to the root user
    > `sudo su -`
3. Change directory to the /var/log directory
    > `cd /var/log`
4. Clean up all old logs
    >`ls *2022*`

    >`rm -f *2022*`
5. Clear cloud-init.log
    > `cat /dev/null > cloud-init.log`
6. Clear lastlog
    > `cat /dev/null > lastlog`
7. Remove old dmesg file
    > `rm -f dmesg.old`
8. Clear cloud-init configs
    > `cloud-init clean`

## Create AEM Publisher Base Image AMI
Now that the AEM Publisher software is configured on the AEM Publisher Generic instance, we need to create the AEM Publisher Base Image AMI to be used in Terraform to create the AEM environment.

### Steps to create AEM Publisher Base Image AMI:
1. Create Image via AWS Console 
(https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-an-ami-ebs.html)
2. Terminate the AEM Publisher Base Image WIP instance

---
# Build AEM Infrastructure

## Update Terraform with AEM Publisher Base Image AMI
Update locals.tf publisher maps with the AEM Publisher Base Image AMI ID
## Update SSO Roles for SSH Access to AEM Instances
Update locals.tf with the NRG Active Directory Security Groups used to grant SSH access to the AEM instances
## Upload AEM packages to s3
Copy packages to install to s3 SAM Artifacts bucket in the AEM software folder
## Add AEM license to Secrets Manager
Update Secrets Manager secret with the AEM license
## Run Terraform To Build Infrastructure
Create a PR with the updates, complete the PR to trigger Terraform workflow to build the infrastructure
## Create AEM Publisher Image Post AEM Install
After configuration of AEM Publisher instances for Single Sign-On, we need to create the AMI, update Terraform, and redeploy so that the launch templates and autoscale groups are updated.

---
# Create Final Publisher AMI

## Create AEM Publisher AMI Post Content Load
After content has been migrated/imported into AEM, we need to create the final AMI, update Terraform with the new AMI, and deploy changes in order to update the Launch Templates.

## AWS Console Work
1. Put AEM Dispatchers in Standby Mode in Autoscale group
    Note: Must set minimum capacity to 0
    author-dispatcher
    www1-dispatcher
2. Put AEM Publishers in Standby Mode in Autoscale group 
    Note: Must set minimum capacity to 0
3. Log into Author Publisher and stop AEM
4. Log into www1 Publisher and stop AEM

## Instance Work:
1. Stop AEM Author (systemctl stop aem)
2. Stop AEM Publishers (systemctl stop aem)
3. Stop AWS Logs Service (service stop awslogs)
4. Clear cloud-init (cloud-init clean)
5. Clean up logs from /var/log
6. Clean up AEM logs
7. Clear history (centos, aem, root)
    history -c
    cat /dev/null > .bash_history

## AWS Console Work:
1. Create Image via AWS Console for Author & WWW Publishers
AMI Naming Convention:
CentOS AEM Author Publisher Image - Post AEM Install
CentOS AEM WWW Publisher Image - Post AEM Install

## AWS Console Work:
1. Put AEM Publishers to InService Mode in Autoscale group 
    - Note: Must set minimum capacity to 1
2. Put AEM Dispatchers to InService Mode in Autoscale group 

## Terraform Work:
1. Update Terraform w/ new Publisher AMIs
2. Create PR and apply Terraform

## AWS Console Work:
1. Perform instance refresh on Dispatcher/Publishers via Autoscale Group - Instance Refresh 


---
# Additional Reference
- Creating initial AEM AMIs w/ Adobe Pre-requisites
    - Dispatcher
    - Publisher
- SSSD
  - Network requirements
  - Required s/w packages
  - Obfuscated password
  - Links to documentation