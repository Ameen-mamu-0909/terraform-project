locals {
    common_tags = {
        project_name = var.project_name
        environment = var.environment
        terraform =  true
    }
    Name = "${var.project_name}-${var.environment}" #terraform-dev
}