#!/bin/bash
set -e

echo "🔧 Initializing backend setup..."

PROJECT_DIR=$(pwd)
BACKEND_MODULE_DIR="${PROJECT_DIR}/modules/remote_backend"
TEMP_DIR="${PROJECT_DIR}/backend-setup"

mkdir -p "$TEMP_DIR"

cat > "${TEMP_DIR}/main.tf" <<EOF
provider "aws" {
  region = "us-east-1"
}

module "remote_backend" {
  source              = "${BACKEND_MODULE_DIR}"
  bucket_name         = "terraform-state-bucket"
  dynamodb_table_name = "terraform-locks"
  tags = {
    Project     = "secure-webapp"
    Environment = "dev"
  }
}
EOF

cd "$TEMP_DIR"

echo "🚀 Initializing Terraform..."
terraform init -input=false

echo "🏗️  Creating backend resources (S3 + DynamoDB)..."
terraform apply -auto-approve

echo "✅ Backend resources created successfully."

BUCKET_NAME=$(terraform output -raw s3_bucket_name)
TABLE_NAME=$(terraform output -raw dynamodb_table_name)

echo "--------------------------------------"
echo "🪣 S3 Bucket:      $BUCKET_NAME"
echo "📋 DynamoDB Table: $TABLE_NAME"
echo "--------------------------------------"

cd "$PROJECT_DIR"
echo "🎯 Backend setup completed. You can now run:"
echo "terraform init -reconfigure"

