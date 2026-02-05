# Terraform Google Cloud Storage Project

This Terraform project provisions a Google Cloud Storage bucket with auto-expiration lifecycle rules for the project `dark-passage-449910-v7`.

## Overview

The project creates a Google Cloud Storage bucket with the following characteristics:
- **Bucket Name**: `dark-passage-449910-v7`
- **Location**: US
- **Force Destroy**: Enabled (allows deletion without emptying the bucket first)
- **Lifecycle Rule**: Automatically aborts incomplete multipart uploads after 1 day

## Prerequisites

Before using this Terraform configuration, ensure you have:

1. **Terraform installed** (version 1.0+)
2. **Google Cloud SDK** installed and configured
3. **Authentication** set up for Google Cloud:
   ```bash
   gcloud auth application-default login
   ```
4. **Appropriate IAM permissions** for the target project

## Project Structure

```
terraform/
├── main.tf              # Main Terraform configuration
├── .gitignore          # Git ignore file for Terraform projects
├── keys/               # Directory for service account keys (gitignored)
│   └── my-keys.json    # Google Cloud service account credentials
├── .terraform/         # Terraform plugin cache (gitignored)
├── .terraform.lock.hcl # Dependency lock file (gitignored)
└── terraform.tfstate   # Terraform state file (gitignored)
```

## Usage

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Plan the Infrastructure

```bash
terraform plan
```

### 3. Apply the Configuration

```bash
terraform apply
```

### 4. Destroy the Infrastructure (when needed)

```bash
terraform destroy
```

## Configuration Details

### Provider Configuration

- **Provider**: Google Cloud Platform
- **Project ID**: `dark-passage-449910-v7`
- **Region**: `us-central1`
- **Provider Version**: `7.18.0`

### Resource Details

#### Google Storage Bucket (`google_storage_bucket.auto-expire`)

- **Name**: `dark-passage-449910-v7`
- **Location**: US
- **Force Destroy**: `true` - Allows bucket deletion even if it contains objects
- **Lifecycle Rule**: 
  - **Condition**: Objects older than 1 day
  - **Action**: Abort incomplete multipart uploads

## Security Considerations

- The `keys/` directory contains sensitive credentials and is excluded from version control
- Terraform state files are excluded from version control to prevent sensitive data exposure
- Consider using remote state storage (e.g., Google Cloud Storage) for team collaboration
- Use Terraform workspaces for managing multiple environments

## Environment Variables

You can configure the following environment variables:

```bash
export GOOGLE_PROJECT="dark-passage-449910-v7"
export GOOGLE_REGION="us-central1"
export GOOGLE_CREDENTIALS="$(pwd)/keys/my-keys.json"
```

## Best Practices

1. **Never commit sensitive data** (credentials, state files, .tfvars with secrets)
2. **Use remote state storage** for team environments
3. **Implement proper IAM roles** instead of using service account keys when possible
4. **Enable versioning** on production buckets if needed
5. **Use lifecycle rules** to manage storage costs
6. **Regular backup of Terraform state** files

## Troubleshooting

### Common Issues

1. **Authentication Error**: Ensure your Google Cloud credentials are properly configured
2. **Permission Denied**: Verify your account has the necessary IAM roles
3. **Bucket Already Exists**: The bucket name might be taken or already exists

### Debug Mode

Run Terraform with verbose logging:

```bash
export TF_LOG=DEBUG
terraform plan
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Contact

For questions or issues related to this Terraform configuration, please open an issue in the repository.
