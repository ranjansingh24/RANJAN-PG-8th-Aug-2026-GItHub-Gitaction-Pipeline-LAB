# RANJAN-PG-8th-Aug-2026-GItHub-Gitaction-Pipeline-LAB

Automated CI/CD Pipeline for Azure Infrastructure using Terraform and GitHub Actions.

## 🚀 Repository Structure

```
├── .github/
│   └── workflows/
│       └── terraform-ci-cd.yml    # GitHub Actions Workflow Pipeline
├── Environment/
│   ├── DEV/                       # Development Environment Terraform Configuration
│   └── Prod/                      # Production Environment Terraform Configuration
└── Moudle/                        # Reusable Azure Terraform Modules
    ├── Azurerm_Resource_Group
    ├── Azurerm_Subnet
    ├── Azurerm_Virtual_Network
    ├── azurerm_Bastions
    ├── azurerm_Publicip
    ├── azurerm_Storage_Account
    ├── azurerm_Storage_Container
    ├── azurerm_lb
    ├── azurerm_nat_gateway
    ├── azurerm_network_interface
    ├── azurerm_network_security_group
    └── azurerm_virtual_machine
```

---

## 🔐 Required GitHub Secrets Configuration

Before running the workflow, configure the following secrets in your GitHub repository (**Settings** -> **Secrets and variables** -> **Actions** -> **New repository secret**):

| Secret Name | Description |
|---|---|
| `AZURE_CLIENT_ID` | Service Principal Client (Application) ID |
| `AZURE_CLIENT_SECRET` | Service Principal Client Secret |
| `AZURE_TENANT_ID` | Azure Active Directory Tenant ID |
| `AZURE_SUBSCRIPTION_ID` | Target Azure Subscription ID |

*(Alternatively, you can provide `AZURE_CREDENTIALS` as a JSON string generated from `az ad sp create-for-rbac`)*

---

## ⚙️ GitHub Actions Workflow Pipeline (`terraform-ci-cd.yml`)

The pipeline supports three execution modes:

### 1. Push Trigger (Continuous Integration)
- **Triggers on**: Pushes to `main`, `master`, or `feature/**` branches affecting `Environment/**` or `Moudle/**`.
- **Actions**:
  - `terraform fmt -check` (Format verification across modules)
  - `terraform validate`
  - `terraform plan`

### 2. Pull Request Trigger
- **Triggers on**: PRs targeted to `main` or `master`.
- **Actions**: Validates code syntax and generates a plan preview.

### 3. Manual Workflow Dispatch (`workflow_dispatch`)
- **Triggers on**: Manual run from **Actions** tab in GitHub.
- **Inputs**:
  - **Environment**: Select `DEV` or `Prod`
  - **Action**: Select `plan`, `apply`, or `destroy`

---

## 🛠 Local Formatting & Validation Commands

To format all files locally before pushing:
```bash
terraform fmt -recursive
```

