# Replace this with the secure defaults of the resources your module manages: one policy for each, with
# its tests in tests/. A resource group has no secure default, so the placeholder asks for a tag.
policy {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 5.0.0, < 6.0.0"
    }
  }
}

resource_policy "azurerm_resource_group" "tagged" {
  enforcement_level = "advisory"

  enforce {
    condition     = attrs.tags != null ? core::length(attrs.tags) > 0 : false
    error_message = "Set tags, so that the owner and the cost of the resource group can be found."
  }
}
