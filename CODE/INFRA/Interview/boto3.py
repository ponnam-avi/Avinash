import boto3

# Question: "List all EC2 instances with their state"
def list_instances():
    ec2 = boto3.client('ec2')
    response = ec2.describe_instances()
    
    for reservation in response['Reservations']:
        for instance in reservation['Instances']:
            print(f"ID: {instance['InstanceId']}, State: {instance['State']['Name']}")

list_instances()

S3 BUCKET OPERATIONS

import boto3

# Question: "List all S3 buckets and their sizes"
def list_buckets():
    s3 = boto3.client('s3')
    buckets = s3.list_buckets()
    
    for bucket in buckets['Buckets']:
        print(f"Bucket: {bucket['Name']}, Created: {bucket['CreationDate']}")

# Question: "Upload a file to S3"
def upload_file(file_name, bucket, key):
    s3 = boto3.client('s3')
    s3.upload_file(file_name, bucket, key)
    print(f"Uploaded {file_name} to {bucket}/{key}")

list_buckets()

IAM Users

import boto3

# Question: "List all IAM users"
def list_users():
    iam = boto3.client('iam')
    users = iam.list_users()
    
    for user in users['Users']:
        print(f"User: {user['UserName']}, Created: {user['CreateDate']}")

list_users()

Lambda Functions

import boto3

# Question: "List all Lambda functions"
def list_functions():
    lambda_client = boto3.client('lambda')
    functions = lambda_client.list_functions()
    
    for func in functions['Functions']:
        print(f"Function: {func['FunctionName']}, Runtime: {func['Runtime']}")

list_functions()


EC2 INSTANCE CREATION/ START OR STOP

import boto3

def stop_instances_by_tag(tag_key, tag_value):
    ec2 = boto3.client('ec2')
    
    # Find instances with specific tag
    response = ec2.describe_instances(
        Filters=[{'Name': f'tag:{tag_key}', 'Values': [tag_value]}]
    )
    
    instance_ids = []
    for reservation in response['Reservations']:
        for instance in reservation['Instances']:
            instance_ids.append(instance['InstanceId'])
    
    # Stop instances
    if instance_ids:
        ec2.stop_instances(InstanceIds=instance_ids)
        print(f"Stopped instances: {instance_ids}")

# Usage
stop_instances_by_tag('Environment', 'Dev')


import boto3

def create_bucket(bucket_name, region='us-east-1'):
    s3 = boto3.client('s3', region_name=region)
    
    if region == 'us-east-1':
        s3.create_bucket(Bucket=bucket_name)
    else:
        s3.create_bucket(
            Bucket=bucket_name,
            CreateBucketConfiguration={'LocationConstraint': region}
        )
    
    print(f"Created bucket: {bucket_name}")

create_bucket('my-test-bucket-12345')

CLOUDWATCH METRICS 

import boto3
from datetime import datetime, timedelta

def get_cpu_metrics(instance_id):
    cloudwatch = boto3.client('cloudwatch')
    
    end_time = datetime.utcnow()
    start_time = end_time - timedelta(hours=1)
    
    response = cloudwatch.get_metric_statistics(
        Namespace='AWS/EC2',
        MetricName='CPUUtilization',
        Dimensions=[{'Name': 'InstanceId', 'Value': instance_id}],
        StartTime=start_time,
        EndTime=end_time,
        Period=300,
        Statistics=['Average']
    )
    
    for point in response['Datapoints']:
        print
