# Azure Cost Visibility Dashboard Architecture

## 1. Architecture Overview

This project uses Microsoft Azure services to monitor subscription spending and deliver budget notifications through email.

Terraform manages the infrastructure.

The main notification flow is:

```mermaid
flowchart TD
    A["Azure Subscription"] --> B["Azure Cost Management Budget"]
    B -->|Actual cost exceeds threshold| C["Azure Monitor Action Group"]
    C --> D["Email Receiver"]
    D --> E["Gmail Inbox"]
```

## 2. Infrastructure Components

### Azure Resource Group

Name: `rg-cost-dashboard-abdullahisaid`

Purpose:
- Organizes the project resources.
- Provides a common management scope.
- Makes resource administration easier.

### Log Analytics Workspace

Name: `law-cost-abdullahisaid`

Purpose:
- Provides a workspace for centralized log collection.
- Can support future monitoring and analysis.

Current configuration:
- Pricing tier: PerGB2018
- Retention: 30 days

Subscription Diagnostic Settings are not currently configured to send logs to this workspace.

### Azure Cost Management Budget

Name: `budget-cost-abdullahisaid`

Configuration:
- Budget amount: $200 USD.
- Time grain: Monthly.
- Threshold type: Actual.
- Operator: GreaterThan.
- Start date: January 1, 2027.

Notification thresholds:

| Threshold | Budget Amount |
|---|---:|
| 25% | $50 |
| 50% | $100 |
| 100% | $200 |

Each notification references the Azure Monitor Action Group.

### Azure Monitor Action Group

Name: `ag-cost-alerts-abdullahisaid`

Purpose:
- Receives Azure budget alert notifications.
- Sends email notifications to the configured email receiver.

Email receiver:
- Name: `owner-email`
- Common Alert Schema: Enabled.
- Receiver status: Enabled.

Email test:
- Test notification successfully received.

### Azure Logic App

Name: `la-cost-alert-abdullahisaid`

Purpose:
- Reserved for future workflow automation.

Current status:
- Workflow resource: Enabled.
- Trigger: Not configured.
- Actions: Not configured.
- Action Group Logic App receiver: Not configured.

The Logic App is not currently part of the active email notification flow.

## 3. Notification Workflow

1. Azure Cost Management evaluates actual subscription spending against the configured budget.
2. When spending exceeds a configured threshold, Azure generates a budget notification.
3. The notification references the configured Action Group.
4. The Action Group sends an email notification to the configured email receiver.
5. The user receives the notification in Gmail.

## 4. Infrastructure as Code

Terraform manages the following resources:

| Terraform Resource | Azure Service |
|---|---|
| `azurerm_resource_group` | Resource Group |
| `azurerm_log_analytics_workspace` | Log Analytics |
| `azurerm_monitor_action_group` | Action Group |
| `azurerm_consumption_budget_subscription` | Subscription Budget |
| `azurerm_logic_app_workflow` | Logic App |

Terraform state is stored locally for this learning project and must not be committed to GitHub.

## 5. Security Considerations

- Keep Terraform state files private.
- Exclude `.tfvars` files from version control.
- Never publish workspace shared keys or credentials.
- Use least-privilege access.
- Review Azure resource costs regularly.
- Protect GitHub repositories from accidental secret exposure.

## 6. Cost Considerations

Azure Budgets provide notifications but do not enforce a hard spending cap.

The Log Analytics Workspace may incur ingestion and retention charges if data is sent to it.

The Logic App may incur charges when workflow triggers and actions are executed.

Review Azure pricing and usage before enabling additional services.

## 7. Validation Results

| Component | Result |
|---|---|
| Terraform validate | PASS |
| Terraform plan | PASS |
| Resource Group | PASS |
| Log Analytics Workspace | PASS |
| Azure Budget | PASS |
| Action Group | PASS |
| Gmail test notification | PASS |
| Logic App workflow | Pending |
| Subscription diagnostic logs | Not configured |

## 8. Future Improvements

- Implement a Logic App workflow.
- Integrate additional monitoring data.
- Create a dashboard for visual cost analysis.
- Add automated deployment through GitHub Actions.
- Improve monitoring and reporting.

## 9. Project Purpose

This project demonstrates practical skills in:

- Microsoft Azure administration.
- Terraform and Infrastructure as Code.
- Azure Cost Management.
- Azure Monitor and Action Groups.
- Cloud resource management.
- Basic cloud security and cost optimization.