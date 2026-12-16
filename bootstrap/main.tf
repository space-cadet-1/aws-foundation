# Block One will outline the provider
terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }
}
# Block Two will outline the settings for the provider
provider "aws" {
    region = "eu-west-2"
  
}
# Block Three will outline the resources used in this infrustructure 
resource "aws_budgets_budget" "brokie" {
    name = "budget-brokie-monthly"
    budget_type = "COST"
    limit_amount = "10"
    limit_unit = "USD"
    time_unit = "MONTHLY"

    # Notification block to set up alerts for the budget resource 
notification {
    comparison_operator = "GREATER_THAN"
    threshold = 100
    threshold_type = "PERCENTAGE"
    notification_type = "FORECASTED"
    subscriber_email_addresses = ["moduldar@gmail.com"]

 } 
 notification {
    comparison_operator = "GREATER_THAN"
    threshold = 50
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_email_addresses = ["moduldar@gmail.com"]

 } 
 notification {
    comparison_operator = "GREATER_THAN"
    threshold = 100
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_email_addresses = ["moduldar@gmail.com"]

 } 
  
}
