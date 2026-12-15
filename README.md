# Centralized Hub-and-Spoke VPC architecture using Terraform, Packer, AWS PrivateLink, SSM and S3

The objective is to deploy private EC2 instances that can install SSM Agent, connect through Session Manager, and upload/download S3 objects without requiring:
- NAT Gateway
- Internet Gateway
- Public IP addresses
- S3 Gateway Endpoint
- SSH access for EC2 management after deployment

# Target architecture

# Network Design (Singapore)

Resource |	Name |	CIDR
--- | ---| --- 
Hub VPC | vpc-hub-sg |	10.0.0.0/16
Spoke 01 VPC |	vpc-spoke-01-sg |	10.1.0.0/16
Spoke 02 VPC |	vpc-spoke-02-sg |	10.2.0.0/16
Hub private subnet |	private-subnet-hub-sg |	10.0.1.0/24
Spoke 01 private subnet |	private-subnet-spoke-01-sg |	10.1.1.0/24
Spoke 02 private subnet |	private-subnet-spoke-02-sg |	10.2.1.0/24


# Implementation

## Build Image using Packer


   *Prerequisite*

   **Install Packer and Pakcer Plugin**

   Install Packer by following the official installation guide: [Install Packer Official Link](https://developer.hashicorp.com/packer/install)



   Install Packer Plugin ```packer plugins install github.com/hashicorp/amazon```

   Verify ```packer plugins installed```

**Find configuraiton file under 01_ami.**

Run the below command to build customer AMI image. 

```packer build -var-file="variables.pkrvars.hcl" . ```

## Create Folders to Separate as Module and separate terrafrom Sate

01_ami
   aws_linux_image.pkr.hcl
   variables.pkr.hcl
   variables.pkrvars.hcl
02_VPC
   providers.tf
   vpc.tf
   subnets.tf
   route_table.tf
   variables.tf
   terraform.tfvars
   outputs.tf
03_VCP_Peering
   data.tf
   providers.tf
   vpc_peering.tf
   route.tf
   variables.tf
   terraform.tfvars
   outputs.tf
04_Security_Group
   data.tf
   providers.tf
   security_group.tf
   security_groups_rules.tf
   variables.tf
   terraform.tfvars
   outputs.tf
05_End_Points
   data.tf
   providers.tf
   entpoints.tf
   variables.tf
   terraform.tfvars
   outputs.tf

06_Session_Manager
07_Storage_S3
08_Private_Hosted_Zones
09_Computes

## Write Terraform Codes under Each Folders 


## Scenario Verfication (Privat Dns Enable/Disable)

*SSM Message Endpoints*
```
aws ec2 describe-vpc-endpoints \
  --vpc-endpoint-ids vpce-08e9f25d712eeae03\
  --region ap-southeast-1 \
  --profile terraform-cli-admin \
  --output json
  
```
When Private DNS Enabled False, Expected Output:
```"PrivateDnsEnabled": false,
            "RequesterManaged": false,
            "NetworkInterfaceIds": [
                "eni-05089482475f13579"
            ],
            "DnsEntries": [
                {
                    "DnsName": "vpce-08e9f25d712eeae03-fo9lnvun.ssmmessages.ap-southeast-1.vpce.amazonaws.com",
                    "HostedZoneId": "Z18LLCSTV4NVNL"
                },
                {
                    "DnsName": "vpce-08e9f25d712eeae03-fo9lnvun-ap-southeast-1a.ssmmessages.ap-southeast-1.vpce.amazonaws.com",
                    "HostedZoneId": "Z18LLCSTV4NVNL"
                }
            ],
```

*SSM Endpoints*

When Private DNS Enabled False, Expected Output:

```
aws ec2 describe-vpc-endpoints \
  --vpc-endpoint-ids vpce-0cb5aa58013b4590d\
  --region ap-southeast-1 \
  --profile terraform-cli-admin \
  --output json
```

```"PrivateDnsEnabled": false,
            "RequesterManaged": false,
            "NetworkInterfaceIds": [
                "eni-00d47e32d15ce84b9"
            ],
            "DnsEntries": [
                {
                    "DnsName": "vpce-0cb5aa58013b4590d-nesrmq4b.ssm.ap-southeast-1.vpce.amazonaws.com",
                    "HostedZoneId": "Z18LLCSTV4NVNL"
                },
                {
                    "DnsName": "vpce-0cb5aa58013b4590d-nesrmq4b-ap-southeast-1a.ssm.ap-southeast-1.vpce.amazonaws.com",
                    "HostedZoneId": "Z18LLCSTV4NVNL"
                }
            ],
            
```
   

# Troubleshooting

**Check Enable DNS in VPC**

```
min-myat-ko@ubuntu$aws ec2 describe-vpc-attribute   --vpc-id vpc-0c690e8d1febad712   --attribute enableDnsSupport   --region ap-southeast-1   --profi
le terraform-cli-admin
{
    "EnableDnsSupport": {
        "Value": true
    },
    "VpcId": "vpc-0c690e8d1febad712"
}
```