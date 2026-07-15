vpc_name = "nrg-dehq-core-network-dev-vpc"
existing_subnet_id = "subnet-08c5306e975f554bc"

app_instances = {
  "DSP" = {
    name = "NRG-DEV-DSP"
    ami_id = "ami-0c2037ff2344aeedc"
    instance_type = "c6g.xlarge"
    key_name = "dev-key"
    user_data = ""
    vpc_security_group_ids = ["sg-008ab7394be024693","sg-05d1bc8e80dd8e514"]
    tags = {
      Environment = "DEV"
      Application = "DSP"
    } 
  }
}