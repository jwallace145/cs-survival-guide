contract_version = "0.4.0"
project          = "cs-survival-guide"

deployment "publish" {
  uses = "static-site"
  inputs = {
    directory = "site"
  }
}
