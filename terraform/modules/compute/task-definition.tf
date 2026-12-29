
# Frontend ECS Task Definition
resource "aws_ecs_task_definition" "frontend" {
  family                   = "${var.project_name}-${var.environment}-frontend"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"

  execution_role_arn = var.ecs_execution_role_arn
  task_role_arn      = var.ecs_task_role_arn

  container_definitions = jsonencode([
    {
      name      = "frontend"
      image     = "${aws_ecr_repository.frontend.repository_url}:latest"
      essential = true

      portMappings = [
        {
          containerPort = var.frontend_container_port
          protocol      = "tcp"
        }
      ]

      healthCheck = {
        command = [
          "CMD-SHELL",
          "wget -q -T 5 -O /dev/null http://127.0.0.1/ || exit 1"
        ]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = 10
      }

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = "/ecs/${var.project_name}-${var.environment}"
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "frontend"
        }
      }
    }
  ])
}

# Backend ECS Task Definition
resource "aws_ecs_task_definition" "backend" {
  family                   = "${var.project_name}-${var.environment}-backend"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"

  execution_role_arn = var.ecs_execution_role_arn
  task_role_arn      = var.ecs_task_role_arn

  container_definitions = jsonencode([
    {
      name      = "backend"
      image     = "${aws_ecr_repository.backend.repository_url}:latest"
      essential = true

      portMappings = [
        {
          containerPort = var.backend_container_port
          protocol      = "tcp"
        }
      ]

      environment = [
        {
          name  = "PORT"
          value = "5000"
        }
      ]

      # Backend secrets from AWS Secrets Manager
      secrets = [
        {
          name      = "MONGODB_URI"
          valueFrom = "${var.backend_secret_arn}:MONGODB_URI::"
        },
        {
          name      = "JWT_SECRET"
          valueFrom = "${var.backend_secret_arn}:JWT_SECRET::"
        },
        {
          name      = "ADMIN_NAME"
          valueFrom = "${var.backend_secret_arn}:ADMIN_NAME::"
        },
        {
          name      = "ADMIN_EMAIL"
          valueFrom = "${var.backend_secret_arn}:ADMIN_EMAIL::"
        },
        {
          name      = "ADMIN_PASSWORD"
          valueFrom = "${var.backend_secret_arn}:ADMIN_PASSWORD::"
        },
        {
          name      = "CLIENT_URL"
          valueFrom = "${var.backend_secret_arn}:CLIENT_URL::"
        },
        {
          name      = "SMTP_HOST"
          valueFrom = "${var.backend_secret_arn}:SMTP_HOST::"
        },
        {
          name      = "SMTP_PORT"
          valueFrom = "${var.backend_secret_arn}:SMTP_PORT::"
        },
        {
          name      = "SMTP_USER"
          valueFrom = "${var.backend_secret_arn}:SMTP_USER::"
        },
        {
          name      = "SMTP_PASS"
          valueFrom = "${var.backend_secret_arn}:SMTP_PASS::"
        },
        {
          name      = "SMTP_FROM"
          valueFrom = "${var.backend_secret_arn}:SMTP_FROM::"
        }
      ]

      # Backend API health check
      healthCheck = {
        command = [
          "CMD-SHELL",
          "node -e \"require('http').get('http://127.0.0.1:5000/api/health', r => process.exit(r.statusCode === 200 ? 0 : 1)).on('error', () => process.exit(1))\""
        ]
        interval    = 30
        timeout     = 10
        retries     = 3
        startPeriod = 30
      }

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = "/ecs/${var.project_name}-${var.environment}"
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "backend"
        }
      }
    }
  ])
}
