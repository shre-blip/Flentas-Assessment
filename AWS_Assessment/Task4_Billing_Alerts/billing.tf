provider "aws" { region = "us-east-1" }

resource "aws_cloudwatch_metric_alarm" "billing" {
  alarm_name          = "Shreya_Pandey_Billing_Alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "EstimatedCharges"
  namespace           = "AWS/Billing"
  period              = 21600
  statistic           = "Maximum"
  threshold           = 100
  alarm_actions       = []
  dimensions = { Currency = "USD" }
}
