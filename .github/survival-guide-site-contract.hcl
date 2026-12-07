# Non-production account and zone IDs for validating the Guide declaration.
contract_version = "0.13.0"
tooling_account  = "tooling"

account "tooling" {
  aws_account_id = "111111111111"
}
account "jwall-production" {
  aws_account_id = "222222222222"
}

infrastructure "site-bucket" {
  kind       = "s3-bucket"
  visibility = "private"
  on_removal = "retain"
}
infrastructure "public-static-site" {
  kind       = "static-site"
  origin     = { uses = "site-bucket" }
  on_removal = "retain"
}

pipeline "public-site" {
  workload       = "site-publish"
  project_inputs = ["directory"]
}
site "survival-guide" {
  url = "https://survival-guide.jwall.engineering/"
  hosting = {
    resource       = "web"
    environment    = "prod"
    hosted_zone_id = "ZEXAMPLE123456789"
    error_page     = "404.html"
  }
}
project "cs-survival-guide" {
  repository   = "https://github.com/jwallace145/cs-survival-guide"
  deployments  = { publish = { pipeline = "public-site" } }
  site         = "survival-guide"
  environments = { prod = "jwall-production" }

  infrastructure_grants = {
    "s3-bucket" = {
      dependencies         = { "public-static-site" = ["site-bucket"] }
      environments         = ["prod"]
      max_per_project      = 1
      allowed_names        = ["web"]
      approval_required_in = ["prod"]
    }
    "static-site" = {
      infrastructure       = ["public-static-site"]
      environments         = ["prod"]
      max_per_project      = 1
      allowed_names        = ["web"]
      approval_required_in = ["prod"]
    }
  }
}
