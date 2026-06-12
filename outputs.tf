output "instance_id" {
  description = "ID of the EC2 instance."
  value       = aws_instance.lab.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = aws_instance.lab.public_ip
}

output "sns_topic_arn" {
  description = "ARN of the SNS topic used by the CloudWatch alarm."
  value       = aws_sns_topic.cpu_alarm.arn
}

output "cloudwatch_alarm_name" {
  description = "Name of the CloudWatch CPU alarm."
  value       = aws_cloudwatch_metric_alarm.ec2_cpu_high.alarm_name
}
