contract_version = "0.13.0"
project          = "cs-survival-guide"

deployment "publish" {
  inputs = { directory = "site" }
}

resource "web" {
  uses        = "public-static-site"
  environment = "prod"
}
