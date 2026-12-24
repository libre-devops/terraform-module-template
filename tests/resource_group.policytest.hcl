policytest {
  targets = ["resource_group.policy.hcl"]
}

resource "azurerm_resource_group" "tagged" {
  attrs = {
    tags = { environment = "dev" }
  }
}

resource "azurerm_resource_group" "no_tags" {
  expect_failure = true
  attrs = {
    tags = null
  }
}

resource "azurerm_resource_group" "empty_tags" {
  expect_failure = true
  attrs = {
    tags = {}
  }
}
