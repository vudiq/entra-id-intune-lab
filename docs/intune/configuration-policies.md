# Microsoft Intune – Configuration Profiles

## 1. Overview

This section documents the Windows configuration profiles implemented in my Microsoft Intune lab environment.

Configuration profiles provide centralized management of Windows settings, endpoint security and device behavior.

## 2. Objectives

- Configure Windows device settings.
- Deploy security configurations.
- Manage Windows Update policies.
- Apply centralized password and security settings.
- Monitor configuration deployment.
- Understand group-based configuration management.

## 3. Environment

| Component | Configuration |
|---|---|
| Management platform | Microsoft Intune |
| Operating system | Windows 10/11 |
| Enrollment | Windows Autopilot |
| Assignment | Security group |
| Deployment status | Successful |

## 4. Implemented Configuration Areas

The lab includes configuration profiles covering:

| Configuration area | Purpose |
|---|---|
| Windows Update | Manage Windows update behavior |
| Windows Firewall | Configure endpoint firewall settings |
| Microsoft Defender | Manage endpoint protection settings |
| Windows Security | Apply security-related configurations |
| Password settings | Configure password and lock requirements |
| Additional settings | Other configured device settings |

## 5. Deployment and Assignment

Configuration profiles are assigned through a security group.

The configured profiles have been successfully deployed according to the observed Intune deployment status.

This demonstrates centralized configuration management and group-based assignment of Windows endpoint settings.

## 6. Screenshots

Screenshots are stored in:

`../../screenshots/intune/`

Recommended evidence:

- Configuration profile overview.
- Windows Update settings.
- Firewall and Defender settings.
- Password and security settings.
- Group assignment.
- Deployment status.

## 7. Learning Outcomes

- Microsoft Intune configuration management.
- Windows endpoint security.
- Windows Update administration.
- Microsoft Defender configuration.
- Group-based policy assignment.
- Configuration deployment monitoring.
- Centralized Windows device management.

## 8. Future Improvements

- Document individual policy settings.
- Investigate configuration conflicts.
- Expand endpoint security baselines.
- Validate configuration on additional Windows devices.
- Document configuration changes and their impact on device security.
