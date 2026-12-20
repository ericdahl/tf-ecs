resource "aws_ecs_task_definition" "signalfx" {
  count = var.enable_ec2_signalfx ? 1 : 0

  container_definitions = templatefile("templates/tasks/signalfx.json", {
    api_key = var.signalfx_api_key
  })
  family = "signalfx"

  volume {
    name      = "root"
    host_path = "/"
  }

  volume {
    name      = "docker"
    host_path = "/var/run/docker.sock"
  }
}

resource "aws_ecs_service" "signalfx" {
  count = var.enable_ec2_signalfx ? 1 : 0

  cluster             = "tf-cluster"
  name                = "tf-cluster-signalfx"
  task_definition     = aws_ecs_task_definition.signalfx[0].arn
  scheduling_strategy = "DAEMON"
}

