#!/bin/bash

# Update the system
yum update -y

# Install Node.js (using NodeSource repository for latest LTS)
curl -fsSL https://rpm.nodesource.com/setup_lts.x | bash -
yum install -y nodejs

# Install Git
yum install -y git

# Switch to ec2-user to run subsequent commands
sudo -u ec2-user bash << 'EOF'

# Navigate to home directory
cd /home/ec2-user

# Clone the repository from GitHub
# Replace 'YOUR_GITHUB_USERNAME' and 'YOUR_REPO_NAME' with actual values
git clone https://github.com/YOUR_GITHUB_USERNAME/YOUR_REPO_NAME.git

# Navigate to the project directory
cd YOUR_REPO_NAME

# Install dependencies
npm install

# Start the application in background
nohup npm start > app.log 2>&1 &

EOF