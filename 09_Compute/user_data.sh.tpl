#!/bin/bash

set -euxo pipefail

exec > >(tee -a /var/log/ssm-bootstrap.log) 2>&1

AWS_REGION="${aws_region}"
INSTANCE_NAME="${instance_name}"
S3_BUCKET_NAME="${s3_bucket_name}"

SSM_URL="https://s3.$AWS_REGION.amazonaws.com/amazon-ssm-$AWS_REGION/latest/debian_amd64/amazon-ssm-agent.deb"

echo "========================================"
echo "Starting EC2 bootstrap"
echo "Instance: $INSTANCE_NAME"
echo "Region: $AWS_REGION"
echo "S3 Bucket: $S3_BUCKET_NAME"
echo "========================================"

# Step 1: Verify required tools

command -v curl
command -v dpkg

# Step 2: Verify S3 DNS resolution

echo "Checking S3 DNS resolution"

getent ahostsv4 "s3.$AWS_REGION.amazonaws.com"

# Step 3: Download official AWS SSM Agent

echo "Downloading official AWS SSM Agent"

curl \
  --fail \
  --location \
  --retry 10 \
  --retry-all-errors \
  --retry-delay 10 \
  --connect-timeout 10 \
  --max-time 120 \
  "$SSM_URL" \
  --output /tmp/amazon-ssm-agent.deb

# Step 4: Install SSM Agent

echo "Installing SSM Agent"

dpkg -i /tmp/amazon-ssm-agent.deb

# Step 5: Enable and start SSM Agent

echo "Starting SSM Agent"

systemctl daemon-reload
systemctl enable amazon-ssm-agent
systemctl restart amazon-ssm-agent

# Step 6: Verify SSM Agent

systemctl is-active amazon-ssm-agent

# Step 7: Configure default AWS Region

cat > /etc/profile.d/aws-region.sh <<EOF
export AWS_DEFAULT_REGION="$AWS_REGION"
export AWS_REGION="$AWS_REGION"
export LAB_S3_BUCKET="$S3_BUCKET_NAME"
EOF

chmod 644 /etc/profile.d/aws-region.sh

# Step 8: Check AWS CLI availability

if command -v aws >/dev/null 2>&1; then
    aws --version
else
    echo "WARNING: AWS CLI is not installed."
    echo "SSM Agent installation does not require AWS CLI."
fi

echo "========================================"
echo "Bootstrap completed successfully"
echo "========================================"