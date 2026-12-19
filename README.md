# Azure Cost Visibility Dashboard

## Project Overview

The Azure Cost Visibility Dashboard is a cloud cost monitoring project built using Microsoft Azure and Terraform.

The project helps monitor monthly Azure spending and sends email notifications when actual costs exceed configured budget thresholds.

The infrastructure is managed through Terraform using Infrastructure as Code (IaC).

## Project Objectives

- Create and manage Azure infrastructure using Terraform.
- Configure a monthly Azure spending budget.
- Set up automated budget notifications.
- Send email alerts through Azure Monitor Action Groups.
- Use Log Analytics Workspace for future monitoring integration.
- Document cloud infrastructure and security practices.

## Architecture

**Azure Subscription Budget → Azure Monitor Action Group → Email Notification**

See [Architecture Documentation](docs/architecture.md).

## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud platform |
| Terraform | Infrastructure as Code |
| Azure Resource Manager | Resource management |
| Azure Cost Management | Budget monitoring |
| Azure Monitor | Alert management |
| Action Groups | Email notifications |
| Log Analytics | Centralized log workspace |
| PowerShell | Azure administration |
| Git and GitHub | Version control and documentation |

## Azure Resources

| Resource | Name |
|---|---|
| Resource Group | rg-cost-dashboard-abdullahisaid |
| Log Analytics Workspace | law-cost-abdullahisaid |
| Action Group | ag-cost-alerts-abdullahisaid |
| Logic App | la-cost-alert-abdullahisaid |
| Monthly Budget | budget-cost-abdullahisaid |

## Budget Configuration

The project uses a monthly Azure budget of **$200 USD**.

| Threshold | Amount |
|---|---:|
| 25% | $50 |
| 50% | $100 |
| 100% | $200 |

Notifications use the `Actual` threshold type and `GreaterThan` operator.

The configured budget period starts on January 1, 2027.

## Email Alert Testing

The Azure Monitor Action Group has an email receiver configured.

A test notification was successfully sent and received in the configured Gmail inbox.

**Test result: SUCCESS**

## Terraform Configuration

The project contains:

- `Main.tf`: Azure infrastructure resources.
- `Variables.tf`: Terraform input variables.
- `outputs.tf`: Terraform output values.
- `.terraform.lock.hcl`: Provider dependency lock file.
- `.gitignore`: Excludes state files and local configuration.

## Project Validation

The following checks were completed:

- Terraform formatting.
- Terraform validation.
- Terraform plan.
- Azure resource verification.
- Azure Budget verification.
- Action Group verification.
- Gmail test notification.

Terraform reported:

`No changes. Your infrastructure matches the configuration.`

## Current Implementation Status

- Resource Group: Deployed.
- Log Analytics Workspace: Deployed.
- Azure Budget: Configured.
- Action Group: Enabled.
- Gmail test notification: Successful.
- Logic App: Created and enabled, workflow implementation pending.
- Diagnostic Settings: Not configured.

## Security Considerations

- Terraform state files are excluded from Git.
- Terraform variable files are excluded from Git.
- Shared keys and credentials must never be committed.
- Azure resources should follow least-privilege access principles.
- Budget alerts are notifications, not automatic spending limits.

## Cost Management

Azure Budget notifications help identify when spending reaches configured thresholds.

A budget does not automatically stop Azure resources or prevent additional charges.

Monitor actual Azure usage and remove unnecessary resources when the project is complete.

## Project Structure

```text
cost-dashboard-001/
│
├── Main.tf
├── Variables.tf
├── outputs.tf
├── .terraform.lock.hcl
├── .gitignore
├── README.md
│
├── docs/
│   └── architecture.md
│
└── evidence/
    └── screenshots/
```

## Author

**Abdullahi Said**

Cloud Infrastructure | Azure | Terraform | Cybersecurity

## Disclaimer

This project was created for hands-on learning and portfolio development. Azure resource usage may incur charges depending on configuration and consumption.