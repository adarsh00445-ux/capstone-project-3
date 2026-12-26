
# Frontend CPU alarm
resource "aws_cloudwatch_metric_alarm" "frontend_cpu" {
  alarm_name          = "${var.project_name}-${var.environment}-frontend-high-cpu"
  alarm_description   = "Frontend ECS CPU utilization is above 80%"
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods = 2
  metric_name        = "CPUUtilization"
  namespace          = "AWS/ECS"
  period             = 60
  statistic          = "Average"
  threshold          = 80
  treat_missing_data = "notBreaching"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.frontend_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# Backend CPU alarm
resource "aws_cloudwatch_metric_alarm" "backend_cpu" {
  alarm_name          = "${var.project_name}-${var.environment}-backend-high-cpu"
  alarm_description   = "Backend ECS CPU utilization is above 80%"
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods = 2
  metric_name        = "CPUUtilization"
  namespace          = "AWS/ECS"
  period             = 60
  statistic          = "Average"
  threshold          = 80
  treat_missing_data = "notBreaching"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.backend_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# Frontend memory alarm
resource "aws_cloudwatch_metric_alarm" "frontend_memory" {
  alarm_name          = "${var.project_name}-${var.environment}-frontend-high-memory"
  alarm_description   = "Frontend ECS memory utilization is above 80%"
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods = 2
  metric_name        = "MemoryUtilization"
  namespace          = "AWS/ECS"
  period             = 60
  statistic          = "Average"
  threshold          = 80
  treat_missing_data = "notBreaching"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.frontend_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

# Backend memory alarm
resource "aws_cloudwatch_metric_alarm" "backend_memory" {
  alarm_name          = "${var.project_name}-${var.environment}-backend-high-memory"
  alarm_description   = "Backend ECS memory utilization is above 80%"
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods = 2
  metric_name        = "MemoryUtilization"
  namespace          = "AWS/ECS"
  period             = 60
  statistic          = "Average"
  threshold          = 80
  treat_missing_data = "notBreaching"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.backend_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}
