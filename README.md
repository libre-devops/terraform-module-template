<!--
  This is the template for every Libre DevOps Terraform module. When you create a module from it:
    - replace the title, tagline, and the CI workflow / repo name in the badge URLs
    - replace the resources in main.tf, and the variables, outputs, and examples to match
    - replace the policy in policies/ and its test in tests/ with one for each secure default of the
      module, named after the repository. A module with nothing worth a policy has neither, and no
      policy step in ci.yml
    - run `just docs` (or Sort-LdoTerraform.ps1) to regenerate the section between the markers
-->
<!--
  Keep the title and badges OUTSIDE the centered <div>: the Terraform Registry's markdown renderer
  does not parse markdown inside an HTML block, so a # heading or [![badge]] in the div renders as
  literal text on the registry. Only the logo (HTML) goes in the div.
-->
<div align="center">
  <a href="https://libredevops.org">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://libredevops.org/assets/libre-devops-white.png">
      <img alt="Libre DevOps" src="https://libredevops.org/assets/libre-devops-black.png" width="300">
    </picture>
  </a>
</div>

# Terraform Module Template

A starting point for Libre DevOps Terraform modules: the standard file layout, examples, tests, and tooling.

[![CI](https://github.com/libre-devops/terraform-module-template/actions/workflows/ci.yml/badge.svg)](https://github.com/libre-devops/terraform-module-template/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/libre-devops/terraform-module-template?sort=semver&label=release)](https://github.com/libre-devops/terraform-module-template/releases/latest)
[![Terraform Registry](https://img.shields.io/badge/registry-libre--devops-7B42BC?logo=terraform&logoColor=white)](https://registry.terraform.io/namespaces/libre-devops)
[![License](https://img.shields.io/github/license/libre-devops/terraform-module-template)](./LICENSE)

---

## Usage

```hcl
module "this" {
  source = "libre-devops/<module>/azurerm"

  name     = "rg-ldo-uks-dev-01"
  location = "uksouth"
  tags     = { environment = "dev" }
}
```

## Examples

- [`examples/minimal`](./examples/minimal) - the smallest valid call (required inputs only).
- [`examples/complete`](./examples/complete) - every supported input exercised.

## Terraform policy

[`policies`](./policies) holds [Terraform policies](https://developer.hashicorp.com/terraform/policy) for
the resources this module manages. In an HCP Terraform or Terraform Enterprise policy set they check
every plan, whichever module or resource block a resource comes from.

| Policy | Resource | What it asks for |
|--------|----------|------------------|
| `tagged` | `azurerm_resource_group` | Set tags, so that the owner and the cost of the resource group can be found. |

They warn and never stop a run, and the module works the same without them. To use them, copy the
folder at a release tag into the repository behind your policy set, and raise `enforcement_level` on
the ones that should stop a run. They need Terraform 1.17 or later. `just policy` checks them with
[`tfpolicy`](https://developer.hashicorp.com/terraform/policy/install), and the
[Terraform policy standards](https://libredevops.org/docs/documents/terraform-policy-standards) say how
they are written.

## Developing

Local work needs **PowerShell 7+** and **[`just`](https://github.com/casey/just)**, because the recipes
wrap the [LibreDevOpsHelpers](https://www.powershellgallery.com/packages/LibreDevOpsHelpers)
PowerShell module (the same engine the `libre-devops/terraform-azure` action runs in CI). Install
just with `brew install just`, or `uv tool add rust-just` then `uv run just <recipe>`.

Run `just` to list recipes: `just update-ldo-pwsh` (install or force-update LibreDevOpsHelpers from
PSGallery), `just validate`, `just scan` (Trivy only), `just pwsh-analyze` (PSScriptAnalyzer only),
`just schema-coverage` (every provider argument and block exposed; needs uv), `just plan`,
`just apply`, `just destroy`, `just e2e`, `just test`, `just policy` (the Terraform policies and
their tests; needs tfpolicy), and `just docs` (the plan/apply/destroy recipes mirror the action,
including the storage firewall dance; `just e2e` applies an example then always destroys it,
defaulting to `minimal`, so nothing is left running). Releasing is also `just`:
`just increment-release [patch|minor|major]` bumps, tags, and publishes a GitHub release, and the
Terraform Registry picks up the tag.

## Security scan exceptions

This module is scanned with [Trivy](https://github.com/aquasecurity/trivy); HIGH and CRITICAL
findings fail the build. Any waiver is a deliberate, reviewed decision, never a way to quiet a
finding that should be fixed. Waivers live in [`.trivyignore.yaml`](./.trivyignore.yaml) (the
machine-applied source of truth, passed to Trivy with `--ignorefile`) and are mirrored in the table
below so the reason is auditable.

| Trivy ID | Resource | Finding | Justification |
|----------|----------|---------|---------------|
| _None_   |          |         |               |

To add an exception: add an entry to `.trivyignore.yaml` (`id`, optional `paths` to scope it, and a
`statement` recording why), then add a matching row here. Where the finding is out of this module's
scope, point the justification at the Libre DevOps module that does address it (for example the
private-endpoint module). Both the file and this table are reviewed in the pull request.

## Reference

The Requirements, Providers, Inputs, Outputs, and Resources below are generated by `terraform-docs`.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.17.0, < 2.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 5.0.0, < 6.0.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 5.0.0, < 6.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_resource_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_resource_groups"></a> [resource\_groups](#input\_resource\_groups) | List of resource groups to create. | <pre>list(object({<br/>    name       = string<br/>    location   = string<br/>    tags       = optional(map(string), {})<br/>    managed_by = optional(string)<br/>    timeouts = optional(object({<br/>      create = optional(string)<br/>      read   = optional(string)<br/>      update = optional(string)<br/>      delete = optional(string)<br/>    }), {})<br/>  }))</pre> | `[]` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_ids"></a> [ids](#output\_ids) | Map of resource group name to its id. |
| <a name="output_names"></a> [names](#output\_names) | Map of resource group name to its name. |
| <a name="output_tags"></a> [tags](#output\_tags) | Map of resource group name to its tags. |
<!-- END_TF_DOCS -->
