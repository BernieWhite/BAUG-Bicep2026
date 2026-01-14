# The State of Infrastructure as Code with Bicep in 2026

This is a source sample repository for a presentation at the Brisbane Azure User Group on 2026-01-14.

## 1 - Rich resource and type discovery

- Basic resource creation and consuming modules.
- Custom types in modules.
- Exporting language elements for reuse.
- Parameter files and extending parameter files.

## 2 - Linting and testing

- [Linting](./bicepconfig.json)
- [Naming and tagging](https://azure.github.io/PSRule.Rules.Azure/setup/setup-naming-and-tagging/)
- [PSRule for Azure](./ps-rule.yaml)

## 3 - Local Deploy

- [Example](./examples/local-deploy.bicepparam)

## 4 - Parameter validation

- [Example](./examples/parameter-validation.bicep)

## 5 - Deploy commands

- [Example](./examples/deploy/main.bicep)

## References

- Awesome Azure Bicep - https://github.com/ElYusubov/AWESOME-Azure-Bicep
- Azure Verified Modules - http://aka.ms/avm
- Register for Bicep community call invites - https://aka.ms/armnews
- Azure Bicep users LinkedIn group - https://www.linkedin.com/groups/13004126/
- Deploy anything blob post by Marco - https://marcogerber.ch/bicep-local-deploy-deploy-anything-using-azure-bicep/
- List of extensions - https://github.com/maikvandergaag/bicep-extensions
- Running with Azure Deployment Stacks - https://youtu.be/aNAVrd1GJJE?si=ZL6hRV7HiZgvIjBP
- Everything you need to know about Bicep in 2024 - https://youtu.be/PbRxWS7MTQk?si=jxQ5b3RsW5RV5Psl
- Building infrastructure as code patterns with Azure Bicep - https://youtu.be/AcLNall-p5A?si=Z5qpsfpHXyXwYo4J
- Going beyond lint with Azure Bicep - https://youtu.be/Leueie0_8TY?si=VhN0O25_TA2O7Dnj
- PSRule for Azure - https://aka.ms/ps-rule-azure
