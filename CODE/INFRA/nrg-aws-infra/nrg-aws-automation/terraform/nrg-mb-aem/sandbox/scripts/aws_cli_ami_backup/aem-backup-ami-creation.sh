#!/bin/bash

sh put-instances-to-standby.sh $1
sh create-ami-from-instance.sh $1
sh put-instances-to-inservice.sh $1