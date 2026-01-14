This repository is a small, example Bicep project used for demoing infrastructure patterns and AI workflows.

Purpose for AI agents
- Help contributors understand and extend Bicep modules and deployment samples under `modules/` and `deployments/`.
- Produce small, focused code changes (modules, parameter files, examples) consistent with the project's metadata and parameter patterns.

Big-picture architecture
- Target scope: resources are primarily authored as `targetScope = 'resourceGroup'` Bicep files. Look in `deployments/` for environment examples and `modules/` for reusable components.
- Modules: each module (e.g. `modules/keyvault/v1/main.bicep`) exports a resource and a small set of parameters (name, location, tags, feature flags). Follow existing parameter names and metadata annotations when adding or updating modules.
- Deployments: sample deployments live under `deployments/contoso/landing-zones/` and demonstrate how modules are consumed and how resource-level settings (soft delete, purge protection, RBAC) are applied.
- Reuse existing modules in the `modules/` folder wherever possible. If a new module is needed, first check if a similar module exists in the AVM registry.
  - You can find a list of AVM modules using the `list_avm_metadata` MCP tool.

Developer workflows & useful commands
- Local editing & validation:
  - Validate templates with the Bicep CLI: `bicep build <file>.bicep` and `bicep decompile <file>.json` for round-trips. When files named `*.bicepparam` or `deploy.bicep` build successfully, run `ps-rule run -f <file>` to check for security and best practices.
  - Use parameter files for environment-specific values (see `deployments/.../*.bicepparam`).

Project-specific conventions & patterns
- Metadata annotations: modules use `metadata` and `@description` and `@metadata({...})` (examples are in `modules/keyvault/v1/main.bicep`). Preserve those when creating new parameters.
- Feature flags: boolean parameters named `use*` (e.g., `useDeployment`, `useTemplate`) control optional features. When adding flags, default to `true` only when the sample shows that behavior.
- Diagnostics/workspace integration: many modules accept `workspaceId` to enable `Microsoft.Insights/diagnosticSettings`. Respect the conditional `if (!empty(workspaceId))` pattern when adding logging outputs.
- Tagging: deployments and modules use `tags` or `env` tag conventions. Maintain simple `env` or `service` tags consistent with examples.

Integration points & external expectations
- Azure resource provider APIs: resources use explicit API versions (e.g., `Microsoft.KeyVault/vaults@2019-09-01` or `@2023-02-01`). Follow the repo's style of pinning an API version rather than using the latest by default.

How to make safe edits
- Keep changes minimal and focused. Update one module or one deployment per change.
- Preserve `metadata` and `@description` lines; they document parameter intent and are used by samples.
- When adding new parameters, include sensible `@allowed`, `@minValue/@maxValue`, or `@metadata` where appropriate (see existing examples).

Examples (referencing repo files)
- Module pattern: `modules/keyvault/v1/main.bicep` — accepts `name`, `location`, `accessPolicies`, `workspaceId`, `tags` and outputs `resourceId`.
- Deployment pattern: `deployments/contoso/landing-zones/subscription-1/rg-app-001/main.bicep` — shows direct resource definitions, conditional diagnostic settings, and a `local` module usage.

When to ask for human review
- Changing API versions for a resource provider.
- Modifying security-sensitive defaults (e.g., turning off `enableSoftDelete` or `enablePurgeProtection`).
- Introducing cross-subscription or management-group scope changes.

If anything is unclear
- Ask for the target environment (subscription/management group), expected naming conventions, and whether PSRule/pattern workflows should run in CI.

Feedback request
- I tried to capture the repo's conventions and useful pointers. Tell me which sections need more detail or any additional files I should reference.
