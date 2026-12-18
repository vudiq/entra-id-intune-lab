# Microsoft Entra ID & Intune – Architecture

## Architecture Overview

The following diagram illustrates the identity and endpoint management architecture implemented in this lab.

```mermaid
flowchart TB
    A["Windows Autopilot"] --> B["Microsoft Entra ID Join"]
    B --> C["Microsoft Intune Enrollment"]

    C --> D["Windows 10/11 Device"]

    D --> E["Compliance Evaluation"]
    D --> F["Configuration Profiles"]

    E --> G["Compliant Device Status"]

    H["Microsoft Entra ID"] --> I["Conditional Access"]

    I --> J["MFA Enforcement"]
    I --> K["Geographical Restriction: Bulgaria"]
    I --> L["Require Compliant Device"]

    B -. "Device identity" .-> H
    G -. "Compliance status" .-> L

    style A fill:#dbeafe,stroke:#2563eb,color:#111827
    style H fill:#dbeafe,stroke:#2563eb,color:#111827
    style C fill:#d1fae5,stroke:#059669,color:#111827
    style E fill:#fef3c7,stroke:#d97706,color:#111827
    style I fill:#ede9fe,stroke:#7c3aed,color:#111827
    style L fill:#d1fae5,stroke:#059669,color:#111827
```

## Implemented Components

| Component | Purpose |
|---|---|
| Windows Autopilot | Automated device provisioning |
| Microsoft Entra ID | Identity and device registration |
| Microsoft Intune | Centralized endpoint management |
| Compliance policies | Evaluate endpoint security |
| Configuration profiles | Apply Windows configurations |
| Conditional Access | Enforce identity-based access controls |
| Device compliance enforcement | Require compliant devices for access |

## Current Integration Status

- Windows device successfully deployed through Autopilot.
- Microsoft Entra ID join completed.
- Device visible in Microsoft Entra ID.
- Device visible in Microsoft Intune.
- Intune synchronization successful.
- Device compliance evaluation successful.
- Conditional Access MFA enforcement enabled.
- Geographical access restriction configured for Bulgaria.
- Conditional Access policy configured to require a compliant device.
- Unmanaged/noncompliant device access successfully blocked during testing.

The compliant-device Conditional Access policy was tested using a dedicated test user. Sign-in logs confirmed that the policy was applied and access was blocked for the noncompliant device.

