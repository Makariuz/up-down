# devops (ignore commit history)

Small Terraform project for creating a Hetzner Cloud server with SSH access and a basic first-boot setup script.

## Prerequisites

- Terraform installed
- A Hetzner Cloud API token
- An SSH public key at `~/.ssh/id_ed25519.pub`

## Setup

Run the setup script first:

```bash
bash scripts/setup.sh dry-run
```

This shows which files will have the `<user>` placeholder replaced with your local username.

If the output looks right, run:

```bash
bash scripts/setup.sh
```

Create a `terraform.tfvars` file in the project root:

```hcl
hcloud_token = "your-hetzner-cloud-api-token"
```

`terraform.tfvars` is ignored by Git, so the token should not be committed.

## Usage

Initialize Terraform:

```bash
terraform init
```

Check the plan:

```bash
terraform plan
```

Create the server:

```bash
terraform apply
```

Terraform will output the server IPv4 address after apply.

Destroy that sucker:

```bash
terraform destroy
```

## Notes

The server boot script creates your user, grants passwordless sudo, copies the SSH authorized keys from root, disables root SSH login, and disables SSH password authentication.
