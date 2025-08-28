#!/bin/bash
# Update system
yum update -y   # use dnf for Amazon Linux 2023 if yum not available

# Install Apache
yum install -y httpd

# Get instance ID from metadata
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

# Install AWS CLI
yum install -y awscli

# Remove Apache default test page
rm -f /etc/httpd/conf.d/welcome.conf

# Create custom index.html (with sudo tee to avoid permission issues)
cat <<EOF | tee /var/www/html/index.html > /dev/null
<!DOCTYPE html>
<html>
<head>
  <title>My Portfolio</title>
  <style>
    @keyframes colorChange {
      0% { color: red; }
      50% { color: green; }
      100% { color: blue; }
    }
    h1 {
      animation: colorChange 2s infinite;
    }
  </style>
</head>
<body>
  <h1>Terraform Project Server 1</h1>
  <h2>Instance ID: <span style="color:green">$INSTANCE_ID</span></h2>
  <p>Welcome to Abhishek Veeramalla's Channel</p>
</body>
</html>
EOF

# Start and enable Apache
systemctl start httpd
systemctl enable httpd
