# Centralized Hub-and-Spoke VPC architecture using Terraform, Packer, AWS PrivateLink, SSM and S3

The objective is to deploy private EC2 instances that can install SSM Agent, connect through Session Manager, and upload/download S3 objects without requiring:
- NAT Gateway
- Internet Gateway
- Public IP addresses
- S3 Gateway Endpoint
- SSH access for EC2 management after deployment

# Target architecture

![Over View Architecture Design](/architecture-drawing/architecture.png)

## High Level Overivew (SSM Connectivity, S3 Connectivity, Security Groups)

![ over view SSM,S3,Security Groups](./architecture-drawing/overview-peering-ssm-s3-connectivity-and-security-design.png)

# Network Design 

Region | 	VPC name | 	VPC CIDR | 	Private subnet
--- | --- | --- | ---
Singapore | 	hub-sg | 	10.0.0.0/16 | 	10.0.1.0/24
Singapore | 	spoke-01-sg | 	10.1.0.0/16 | 	10.1.1.0/24
Singapore | 	spoke-02-sg | 	10.2.0.0/16 | 	10.2.1.0/24
Japan | 	hub-jp | 	10.10.0.0/16 | 	10.10.1.0/24
Japan | 	spoke-01-jp | 	10.11.0.0/16 | 	10.11.1.0/24
Japan | 	spoke-02-jp | 	10.12.0.0/16 | 	10.12.1.0/24
Korea | 	hub-kor | 	10.20.0.0/16 | 	10.20.1.0/24
Korea | 	spoke-01-kor | 	10.21.0.0/16 | 	10.21.1.0/24
Korea | 	spoke-02-kor | 	10.22.0.0/16 | 	10.22.1.0/24


# Security group design
## Hub endpoint security groups

Security group | Region |	Inbound | 	Source
--- | --- | --- | ---
sg-ssm-hub-sg | 	Singapore | 	TCP 443 | 	Singapore Spokes
sg-ssm-hub-jp | 	Japan | 	TCP 443 | 	Japan Spokes
sg-ssm-hub-kor | 	Korea | 	TCP 443 | 	Korea Spokes
sg-s3-hub-sg | 	Singapore | 	TCP 443 | 	All six Spokes

## Spoke EC2 security groups

Security group | Outbound | Destination
--- | --- | ---  
sg-ec2-spoke-01-sg | 	TCP 443 | 	Singapore Hub
sg-ec2-spoke-02-sg | 	TCP 443 | 	Singapore Hub
sg-ec2-spoke-01-jp | 	TCP 443 | 	Japan and Singapore Hubs
sg-ec2-spoke-02-jp | 	TCP 443 | 	Japan and Singapore Hubs
sg-ec2-spoke-01-kor | 	TCP 443 | 	Korea and Singapore Hubs
sg-ec2-spoke-02-kor | 	TCP 443 | 	Korea and Singapore Hubs

# Private Hosted Zone Design

Private Hosted Zone | Associated VPCs
--- | ---
ssm.ap-southeast-1.amazonaws.com | 	Singapore Hub + Spokes
ssmmessages.ap-southeast-1.amazonaws.com | 	Singapore Hub + Singapore Spokes
ec2messages.ap-southeast-1.amazonaws.com | 	Singapore Hub + Singapore Spokes
ssm.ap-northeast-1.amazonaws.com | 	Japan Hub + Japan Spokes
ssmmessages.ap-northeast-1.amazonaws.com | 	Japan Hub + Japan Spokes
ec2messages.ap-northeast-1.amazonaws.com | 	Japan Hub + Japan Spokes
ssm.ap-northeast-2.amazonaws.com | 	Korea Hub + Korea Spokes
ssmmessages.ap-northeast-2.amazonaws.com | 	Korea Hub + Korea Spokes
ec2messages.ap-northeast-2.amazonaws.com | 	Korea Hub + Korea Spokes
s3.ap-southeast-1.amazonaws.com | 	Singapore Hub + All six Spokes(Sg, JP, Kor)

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

*Find in Terraform Configuration Folder Structure*

## Write Terraform Codes under Each Folders 

*Write Terraform codes what I have been written in those folders*

## Run the below command in each folder/module as the orders of folder_number.

```
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

```
# Verification SSM Login

## SSM Login to ec2 instances in Singapore 

Used below command replaing your instance id/region/profile

```
aws ssm start-session --target i-0073fa63d897e2d6c --region ap-southeast-1 --profile terraform-cli-admin

```
Successful Login instance-1 in Singapore:

```
min-myat-ko@ubuntu$aws ssm start-session --target i-0073fa63d897e2d6c --region ap-southeast-1 --profile terraform-cli-admin

Starting session with SessionId: terrafrom-cli-admin-f624gya4kpi7jookykq5r7cxxe
$ bash
ssm-user@ip-10-1-1-201:/usr/bin$ 
```

Verification S3 Access from instance-1 Singapore:

Used those command:

```nslookup s3.ap-southeast-1.amazonaws.com
nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
curl -v https://s3.ap-southeast-1.amazonaws.com
```

Result:

```
ssm-user@ip-10-1-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-1-1-201:/usr/bin$ nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-1-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.203
*   Trying 10.0.1.203:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.203) port 443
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
*  start date: Dec 16 05:37:11 2026 GMT
*  expire date: Jul  2 06:37:11 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S18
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
< x-amz-id-2: wZs0vLWENQNtruw901N16eq+//cQNsGicLxuz3/MX69Z6KstC/GG7kKjto/Xt4x2WGhb+Mp1330+qMwbqumZ6nuYH5NB+5V9
< x-amz-request-id: 8QBK4XHM250M0XGW
< Server: AmazonS3
< Date: Wed, 16 Dec 2026 09:48:01 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
ssm-user@ip-10-1-1-201:/usr/bin$ 
```

**Successful Login instance-2 and S3 Access in Singapore:**

```
min-myat-ko@ubuntu$aws ssm start-session --target i-04e41589b94372d7f --region ap-southeast-1 --profile terraform-cli-admin

Starting session with SessionId: terrafrom-cli-admin-erqfv2brfquno8ijx97bsoa4ly
$ bash
ssm-user@ip-10-2-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-2-1-201:/usr/bin$ nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-2-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.203
*   Trying 10.0.1.203:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.203) port 443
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
*  start date: Dec 16 05:37:11 2026 GMT
*  expire date: Jul  2 06:37:11 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S18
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
< x-amz-id-2: CTIrB/EoPtHMMWwW0ytJVajeCM0EQj33RllyQ49wdC681T5+N2y2f8lV+dNiTaDULOw51fOZpL5XpzKGj1ePsUfYRHczA1VT
< x-amz-request-id: CKZXMT3XW7JHZFF8
< Server: AmazonS3
< Date: Wed, 16 Dec 2026 09:58:04 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
ssm-user@ip-10-2-1-201:/usr/bin$ 
```
**Successful Login instance-1 and S3 Access in Japan:**
```
min-myat-ko@ubuntu$aws ssm start-session --target i-08724b11a67547bc2 --region ap-northeast-1 --profile terraform-cli-admin

Starting session with SessionId: terrafrom-cli-admin-x63it5xstxvcqq63bcjhgp8o8y
$ bash
ssm-user@ip-10-11-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-11-1-201:/usr/bin$ nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-11-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.203
*   Trying 10.0.1.203:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.203) port 443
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
*  start date: Dec 16 05:37:11 2026 GMT
*  expire date: Jul  2 06:37:11 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S18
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
< x-amz-id-2: h7NNffglYsA878tKZiu8AZJeXX8cQmFp9ImhZI0mDb6R+Pvo2IxMs7MFZj5C4wM2GMqpoxB/HV2YPK9SOhr2XaTz/9vQ8GcC
< x-amz-request-id: M0XNC8QXN7KV2RT3
< Server: AmazonS3
< Date: Wed, 16 Dec 2026 10:01:59 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
```
**Successful Login instance-2 and S3 Access in Japan:**

```
min-myat-ko@ubuntu$aws ssm start-session --target i-0c9c1c83a91ed24e8 --region ap-northeast-1 --profile terraform-cli-admin

Starting session with SessionId: terrafrom-cli-admin-yarzhi6dex3pp3rvje5ch277ta
$ bash
ssm-user@ip-10-12-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-12-1-201:/usr/bin$ nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-12-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.203
*   Trying 10.0.1.203:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.203) port 443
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
*  start date: Dec 16 05:37:11 2026 GMT
*  expire date: Jul  2 06:37:11 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S18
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
< x-amz-id-2: XVFWIjgcID4JY4JD30uT5r3locTfNQCbUgIsyZh01hxRdzgGWHOq7UbFnUKMliqZnaDP/00rPHf9oFZckrFy5yEaFS0R+j89
< x-amz-request-id: YEYAMX4S29EH5MEX
< Server: AmazonS3
< Date: Wed, 16 Dec 2026 10:06:18 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
ssm-user@ip-10-12-1-201:/usr/bin$ 
```
**Successful Login instance-1 and S3 Access in Korea:**
```
min-myat-ko@ubuntu$aws ssm start-session --target i-0d46b22f7601c1cd1 --region ap-northeast-2 --profile terraform-cli-admin

Starting session with SessionId: terrafrom-cli-admin-27bpxticisx3jabtf72oytvi4q
$ bash
ssm-user@ip-10-21-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-21-1-201:/usr/bin$ nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-21-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.203
*   Trying 10.0.1.203:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.203) port 443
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
*  start date: Dec 16 05:37:11 2026 GMT
*  expire date: Jul  2 06:37:11 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S18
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
< x-amz-id-2: psdjOurizFPh0XV6o4uRaTAvK6Ot2ah2+PQtfCmDpk/kOPOLOJXK9a6O05SxsK5T9RHIRSyglMQA3E3UG5dbUCEyeV91JSZH
< x-amz-request-id: X483G19M3QD9S9BH
< Server: AmazonS3
< Date: Wed, 16 Dec 2026 10:08:26 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
```
**Successful Login instance-2 and S3 Access in Korea:**

```
min-myat-ko@ubuntu$aws ssm start-session --target i-02b3cf45c08c621db --region ap-northeast-2 --profile terraform-cli-admin

Starting session with SessionId: terrafrom-cli-admin-kaxioq5qdg3s2n8ibt2y8gotfq
$ bash
ssm-user@ip-10-22-1-201:/usr/bin$ nslookup s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-22-1-201:/usr/bin$ nslookup mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Server:         127.0.0.53
Address:        127.0.0.53#53

Non-authoritative answer:
Name:   mmk-s3-centralized-bucket-sg.s3.ap-southeast-1.amazonaws.com
Address: 10.0.1.203

ssm-user@ip-10-22-1-201:/usr/bin$ curl -v https://s3.ap-southeast-1.amazonaws.com
* Host s3.ap-southeast-1.amazonaws.com:443 was resolved.
* IPv6: (none)
* IPv4: 10.0.1.203
*   Trying 10.0.1.203:443...
* Connected to s3.ap-southeast-1.amazonaws.com (10.0.1.203) port 443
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
*  start date: Dec 16 05:37:11 2026 GMT
*  expire date: Jul  2 06:37:11 2027 GMT
*  subjectAltName: host "s3.ap-southeast-1.amazonaws.com" matched cert's "s3.ap-southeast-1.amazonaws.com"
*  issuer: C=US; O=Amazon; CN=Amazon RSA 2048 S18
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
< x-amz-id-2: pjreJKMfllSqkJuUBDIT8tXgjvp75Roaz4sfpoWWUZ8PQ78CoReA27Sd6j2JwFQVtK71u3V5xpLfaAA1lWX32JPcM02yVc6/
< x-amz-request-id: KKTCMVYRSF3C2T7C
< Server: AmazonS3
< Date: Wed, 16 Dec 2026 10:10:31 GMT
< Location: https://aws.amazon.com/s3/
< Content-Length: 0
< 
* Connection #0 to host s3.ap-southeast-1.amazonaws.com left intact
```