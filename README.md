# Microsoft Entra ID & Microsoft Intune Lab

[![Microsoft Entra ID](https://img.shields.io/badge/Microsoft-Entra%20ID-0078D4?logo=microsoft)](https://www.microsoft.com/security/business/microsoft-entra-id)
[![Microsoft Intune](https://img.shields.io/badge/Microsoft-Intune-5E5E5E?logo=microsoft)](https://www.microsoft.com/en-us/security/business/microsoft-intune)
[![Windows](https://img.shields.io/badge/OS-Windows%2010%2F11-0078D4?logo=windows)](https://www.microsoft.com/windows)
[![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?logo=powershell)](https://learn.microsoft.com/en-us/powershell/)

A hands-on Microsoft cloud administration lab demonstrating identity management, endpoint management, Windows Autopilot, device compliance, Conditional Access and Microsoft Graph PowerShell automation.

## Project Overview

This project documents the implementation of a Microsoft Entra ID and Microsoft Intune environment.

The lab focuses on managing identities, deploying Windows devices, applying endpoint security configurations, enforcing identity-based access controls and automating administrative tasks using Microsoft Graph PowerShell.

The goal is to demonstrate practical Microsoft cloud administration skills through real configurations, screenshots, scripts and technical documentation.

## Technologies & Tools

| Technology | Purpose |
|---|---|
| Microsoft Entra ID | Identity and access management |
| Microsoft Intune | Endpoint management |
| Windows Autopilot | Automated Windows provisioning |
| Conditional Access | Identity-based access security |
| MFA | Multi-factor authentication |
| Microsoft Graph PowerShell | Identity and Microsoft 365 administration automation |
| Windows 10/11 | Managed endpoint operating system |
| GitHub | Project documentation and version control |

## Architecture

```mermaid
flowchart TD
    A["Windows Autopilot"] --> B["Microsoft Entra ID Join"]
    B --> C["Microsoft Intune Enrollment"]
    C --> D["Managed Windows Device"]

    D --> E["Compliance Policies"]
    D --> F["Configuration Profiles"]
    E --> G["Compliant Device"]

    H["Microsoft Entra ID"] --> I["Conditional Access"]
    I --> J["MFA Enforcement"]
    I --> K["Bulgaria Location Restriction"]
    I --> L["Require Compliant Device"]

    B -.-> H
    G -.-> L
```

See [Architecture Documentation](docs/architecture/architecture.md).

## Implemented Features

### 1. Microsoft Entra ID

- Identity and access management.
- Security group management.
- Conditional Access policies.
- MFA enforcement.
- Geographical access restriction allowing Bulgaria.

Documentation: [Entra ID](docs/entra-id/)

### 2. Windows Autopilot

- Windows Autopilot configuration.
- Deployment profile assignment.
- Successful Windows device deployment.
- Microsoft Entra ID join.
- Microsoft Intune enrollment.

Documentation: [Windows Autopilot](docs/intune/windows-autopilot.md)

### 3. Microsoft Intune – Compliance

Implemented compliance requirements include:

- Windows Firewall.
- Antivirus.
- Microsoft Defender.
- Additional configured compliance requirements.

The enrolled Windows device successfully reports compliant status.

Documentation: [Compliance Policies](docs/intune/compliance-policies.md)

### 4. Microsoft Intune – Configuration Profiles

Configuration areas include:

- Windows Update.
- Windows Firewall.
- Microsoft Defender.
- Windows security settings.
- Password settings.
- Additional device configurations.

Profiles are assigned through a security group and have been successfully deployed.

Documentation: [Configuration Profiles](docs/intune/configuration-profiles.md)

### 5. Microsoft Intune – Endpoint Security & Application Management

The lab also includes:

- **Microsoft Defender security configurations** – Configured Defender-related endpoint security settings through Intune.
- **Application deployment** – Configured application deployment and assignments through Intune.
- **Windows Update rings** – Configured limited and broad update rings to manage Windows update deployment.

### 6. Entra ID + Intune Integration

The lab demonstrates:

- Device visibility in Microsoft Entra ID.
- Device visibility in Microsoft Intune.
- Successful Intune synchronization.
- Microsoft Entra joined Windows device.
- Intune compliance evaluation.
- Conditional Access integration with Intune device compliance.

A Conditional Access policy requiring devices to be marked as compliant was configured and tested.

Testing confirmed that access from an unmanaged/noncompliant device was blocked by the policy.

Documentation: [Integration](docs/integration/entra-intune-integration.md)

### 7. Microsoft Graph PowerShell Automation

A collection of PowerShell scripts and command examples for Microsoft Entra ID and Microsoft 365 administration.

Topics include:

- Individual and bulk user creation and deletion.
- Microsoft 365 group management.
- License discovery and assignment.
- Microsoft Graph PowerShell installation.
- Authentication to a Microsoft Entra ID tenant.

Documentation and scripts: [Microsoft Graph PowerShell Automation](scripts/microsoft-graph/README.md)

## Screenshots & Evidence

Screenshots documenting the configurations and deployment results are available in:

| Category | Location |
|---|---|
| Entra ID | [screenshots/entra-id](screenshots/entra-id/) |
| Intune | [screenshots/intune](screenshots/intune/) |
| Integration | [screenshots/integration](screenshots/integration/) |

## Repository Structure

```text
entra-id-intune-lab/
│
├── README.md
│
├── docs/
│   ├── architecture/
│   │   └── architecture.md
│   │
│   ├── entra-id/
│   │   └── conditional-access.md
│   │
│   ├── intune/
│   │   ├── windows-autopilot.md
│   │   ├── compliance-policies.md
│   │   └── configuration-profiles.md
│   │
│   └── integration/
│       └── entra-intune-integration.md
│
├── screenshots/
│   ├── entra-id/
│   ├── intune/
│   └── integration/
│
└── scripts/
    └── microsoft-graph/
        ├── README.md
        ├── user-management/
        │   ├── interactive-bulk-create.ps1
        │   ├── interactive-bulk-delete.ps1
        │   ├── user-management-examples.md
        │   └── bulk-user-management-examples.md
        │
        ├── group-management/
        │   └── group-management-examples.md
        │
        ├── license-management/
        │   └── license-management-examples.md
        │
        └── setup/
            └── graph-installation-and-connection.md
```

## Skills Demonstrated

- Microsoft Entra ID administration.
- Conditional Access configuration.
- MFA implementation.
- Windows Autopilot deployment.
- Microsoft Entra join.
- Microsoft Intune device enrollment.
- Windows endpoint management.
- Device compliance policies.
- Configuration profile deployment.
- Group-based policy assignment.
- Microsoft Defender endpoint security configuration.
- Intune application deployment.
- Windows Update ring management.
- Cloud identity and endpoint integration.
- Microsoft Graph PowerShell administration.
- User lifecycle automation.
- Microsoft 365 group and license management.
- Technical documentation using GitHub.

## Future Improvements

- Document Windows Autopilot provisioning in greater detail.
- Expand Microsoft Graph automation.
- Add Intune device reporting and compliance export scripts.
- Expand monitoring and reporting.

## Disclaimer

This is a personal learning and demonstration project. Screenshots and documentation should be sanitized to remove sensitive tenant, user and device information.

---

**Author:** [vudiq](https://github.com/vudiq)

**Repository:** [entra-id-intune-lab](https://github.com/vudiq/entra-id-intune-lab)
