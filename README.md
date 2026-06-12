# CPU Alarm SNS Lab

Terraform project to create an AWS Free Tier friendly EC2 instance, an SNS topic with email subscription, and a CloudWatch alarm that sends an email notification when EC2 CPU usage is high.

## Architecture

```text
EC2 Instance
  -> publishes CPUUtilization metric to CloudWatch
CloudWatch Alarm
  -> checks Average CPUUtilization > 80% for 1 period of 300 seconds
SNS Topic
  -> receives the alarm action
Email Subscription
  -> sends the notification to var.alert_email
```

Resources created:

- EC2 instance in `us-east-1` by default
- Security Group allowing SSH on port `22`
- SNS Topic
- SNS Email Subscription
- CloudWatch Alarm for `AWS/EC2` metric `CPUUtilization`

## Prerequisites

- Terraform installed
- AWS CLI configured with credentials
- Permission to manage EC2, SNS, and CloudWatch resources
- A default VPC in `us-east-1`

## Configure Variables

Create your local variables file from the example:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and set your real email:

```hcl
alert_email = "your-real-email@example.com"
```

Optionally restrict SSH to your public IP:

```hcl
ssh_allowed_cidr = "203.0.113.10/32"
```

Do not commit `terraform.tfvars` if it contains a real email address.

## Terraform Commands

Initialize providers:

```bash
terraform init
```

Format Terraform files:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

Preview changes:

```bash
terraform plan
```

Apply infrastructure:

```bash
terraform apply
```

Or run the helper script:

```bash
./scripts/apply.sh
```

## Confirm SNS Email

After `terraform apply`, AWS SNS sends a confirmation email to `alert_email`.

Open the email with subject similar to `AWS Notification - Subscription Confirmation`, then click `Confirm subscription`.

The subscription must be confirmed before CloudWatch alarm notifications can reach the email inbox.

## Check the CloudWatch Alarm

In the AWS Console:

1. Open CloudWatch.
2. Go to Alarms.
3. Find the alarm named from the Terraform output `cloudwatch_alarm_name`.
4. Confirm the metric is `AWS/EC2 CPUUtilization`.
5. Confirm the alarm action points to the SNS topic from output `sns_topic_arn`.

To generate CPU load for testing, connect to the instance using EC2 Instance Connect or SSH, then run:

```bash
sudo dnf install -y stress-ng
stress-ng --cpu 1 --timeout 600s
```

Wait at least one 5-minute period. If average CPU is above `80`, the alarm should move to `ALARM` and publish to SNS.

## Destroy

Destroy all resources:

```bash
terraform destroy
```

Or run:

```bash
./scripts/destroy.sh
```

After destroy, verify EC2, SNS, and CloudWatch resources are removed.
