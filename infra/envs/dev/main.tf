module "budgets" {
    source = "../../modules/budgets"
    monthly_limit_usd = 10
    alert_email = "moduldar@gmail.com"
  
}
module "data_lake" {
  source      = "../../modules/data_lake"
  project     = var.project       # "foundation", from envs/dev/variables.tf
  environment = var.environment   # "dev"
}
#resource "aws_ce_cost_allocation_tag" "project" {
 #   tag_key = "Project"
  #  status = "Active"
  
#}