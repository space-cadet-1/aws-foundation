module "budgets" {
    source = "../../modules/budgets"
    monthly_limit_usd = 10
    alert_email = "moduldar@gmail.com"
  
}
