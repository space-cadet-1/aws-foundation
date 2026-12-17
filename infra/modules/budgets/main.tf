# Block Three will outline the resources used in this infrustructure 
resource "aws_budgets_budget" "brokie" {
    name = "budget-brokie-monthly"
    budget_type = "COST"
    limit_amount = var.monthly_limit_usd
    limit_unit = "USD"
    time_unit = "MONTHLY"

    # Notification block to set up alerts for the budget resource 
 notification {
    comparison_operator = "GREATER_THAN"
    threshold = 100
    threshold_type = "PERCENTAGE"
    notification_type = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]

 } 
 notification {
    comparison_operator = "GREATER_THAN"
    threshold = 50
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]

 } 
 notification {
    comparison_operator = "GREATER_THAN"
    threshold = 100
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]

 } 
  
}
