# resource "aws_ecs_cluster_capacity_providers" "ecs_cluster_providers" {
#     cluster_name        = aws_ecs_cluster.vpp_registration_ecs_cluster.name

#     capacity_providers  = local.vpp-reg-dev-ecs.capacity_providers

#     default_capacity_provider_strategy {
#       base              = 1
#       weight            = 100
#       capacity_provider = "FARGATE"
#     }
# }

resource "aws_ecs_cluster" "vpp_registration_ecs_cluster" {
    name = local.vpp-reg-dev-ecs.name

    tags = {
        "nrg:Component" = "cluster"
    }
}

resource "aws_ecs_task_definition" "vpp_reg_ecs_task_definition" {
    // Required arguments
    container_definitions   = local.vpp-reg-dev-ecs.container_definition_params
    family                  = local.vpp-reg-dev-ecs.name
    memory                  = local.vpp-reg-dev-ecs.memory

    tags = {
        "nrg:Component" = "task-definition"
    }
}