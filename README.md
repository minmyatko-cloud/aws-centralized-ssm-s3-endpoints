# Centralized Hub-and-Spoke VPC architecture using Terraform, Packer, AWS PrivateLink, SSM and S3 (Lab 01)

The objective is to deploy private EC2 instances that can install SSM Agent, connect through Session Manager, and upload/download S3 objects without requiring:
- NAT Gateway
- Internet Gateway
- Public IP addresses
- S3 Gateway Endpoint
- SSH access for EC2 management after deployment

*Find in the Branch: Multion Region SSM and Centralized S3* in the branch. 

# Target architecture

**Overview Architecture**
![architecture](/architecture-drawing/over-architecture.png)

**Simple Hub-Spoke-Diagram Lab 01

![Overview](/architecture-drawing/Simple-Hub-Spoke-Diagram.png)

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

# Verfiy SSM Login to Instances

**Login to Instance 1 Located in Spoke-01**

```
min-myat-ko@ubuntu$aws ssm start-session --target i-0ed7c83384ee5a3fc

Starting session with SessionId: aws-cli-ae6t4oeq926rlq293bxu7l4rdu
$ bash
ssm-user@ip-10-1-1-201:/usr/bin$ 
```

**Login to Instance 2 Located in Spoke-02**

```
min-myat-ko@ubuntu$aws ssm start-session --target i-013839a2e98b545f5

Starting session with SessionId: aws-cli-hv9ntet8zz2ppahj2k58zntc5q
$ bash
ssm-user@ip-10-2-1-201:/usr/bin$ 
```

**S3 Connectivity Verification from Ec2**

Use the below comand
```
curl -v https://s3.ap-southeast-1.amazonaws.com/
nslookup s3.ap-southeast-1.amazonaws.com

```
```
ssm-user@ip-10-1-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com/
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.91
*   Trying 10.0.1.91:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.91) port 443
* ALPN: curl offers h2,http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
*  CAfile: /etc/ssl/certs/ca-certificates.crt
*  CApath: /etc/ssl/certs
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.3 (IN), TLS handshake, CERT verify (15):
* TLSv1.3 (IN), TLS handshake, Finished (20):
* TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.3 (OUT), TLS handshake, Finished (20):
* SSL connection using TLSv1.3 / TLS_CHACHA20_POLY1305_SHA256 / X25519 / RSASSA-PSS
* ALPN: server did not agree on a protocol. Uses default.
* Server certificate:
*  subject: CN=s3.ap-southeast-1.amazonaws.com
*  start date: Dec 14 02:58:58 2026 GMT
*  expire date: Jun 30 03:58:58 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S25
*  SSL certificate verify ok.
*   Certificate level 0: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 1: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 2: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
* using HTTP/1.x
> GET / HTTP/1.1
> Host: s3.ap-southeast-1.amazonaws.com
> User-Agent: curl/8.5.0
> Accept: */*
> 
< HTTP/1.1 307 Temporary Redirect
< x-amz-id-2: oRvUYGhVbqIcPgzZXPJn48AG9PP4cePWTwQjBUKhL6zArr9LgHGoNJIkUUtLuN6vxI9rP+rUvkvQKTHE1wfQ4hcGvuk80+8M
< x-amz-request-id: S5V43PZFRGZGSGDA
< Server: AmazonS3
< Date: Tue, 15 Dec 2026 09:38:47 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
```

## DNS Resolve Verfification

```
sm-user@ip-10-1-1-201:/usr/bin$ nslookup ssm.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   ssm.ap-southeast-1.amazonaws.com
Address: 10.0.1.42

ssm-user@ip-10-1-1-201:/usr/bin$ nslookup ssmmessages.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   ssmmessages.ap-southeast-1.amazonaws.com
Address: 10.0.1.84

ssm-user@ip-10-1-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.91
```

## Troubleshooting "aws ssm start session"

*Use Below Command*

```
aws ssm start-session \
  --target i-013839a2e98b545f5 \
  --profile terraform-cli-admin \
  --region ap-southeast-1 \
  --debug
```

# Cleanup the Resources

Navigate to each Folder:
e.g



Sequence to clean up the resources

1. 09_Compute
2. 08_Private_Hoste_Zone
3. 07_Storage_S3
4. 06_Session_manager
5. 05_End_points
6. 04_Security_Group
7. 03_VPC_Peering
8. 02_VPC

```
cd 09_Compute
terraform destory -auto-approve
```