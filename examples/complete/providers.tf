provider "azurerm" {
  features {}

  # azurerm 5 registers no resource providers by default; name the ones this example needs, for
  # example ["Microsoft.Network"]. A resource group needs none.
  resource_providers_to_register = []

  storage_use_azuread = true
  use_oidc            = true
}
