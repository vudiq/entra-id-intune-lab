# Microsoft Intune – Device Compliance Policies

## 1. Overview

This section documents the Windows device compliance policies configured in my Microsoft Intune lab environment.

The policies evaluate whether managed Windows devices meet defined organizational security requirements.

## 2. Objectives

- Configure Windows device compliance policies.
- Enforce endpoint security requirements.
- Monitor device compliance status.
- Apply group-based policy assignments.
- Understand the relationship between Intune and Microsoft Entra ID.

## 3. Environment

| Component | Configuration |
|---|---|
| Device management | Microsoft Intune |
| Operating system | Windows 10/11 |
| Enrollment method | Windows Autopilot |
| Identity provider | Microsoft Entra ID |
| Policy assignment | Security group |
| Device status | Compliant |

## 4. Implemented Compliance Requirements

| Requirement | Configuration |
|---|---|
| Firewall | Required |
| Antivirus | Required |
| Microsoft Defender | Configured requirement |
| Additional requirements | Configured; details to be documented |

The compliance policy evaluates the enrolled Windows device against the configured requirements.

## 5. Policy Assignment

The compliance policy is assigned through a security group.

This enables centralized management and allows compliance requirements to be applied to targeted users or devices.

## 6. Compliance Results

The enrolled Windows device currently reports a compliant status in Microsoft Intune.

This demonstrates successful evaluation against the assigned compliance policy.

The device compliance status is also used by a Microsoft Entra Conditional Access policy configured for a dedicated test account.

Testing confirmed that access from an unmanaged/noncompliant device was blocked by the Conditional Access policy.

## 7. Screenshots

Screenshots are stored in:

`../../screenshots/intune/`

Recommended evidence:

- Compliance policy overview.
- Compliance policy settings.
- Group assignment.
- Device compliance status.

## 8. Learning Outcomes

- Intune compliance policy administration.
- Windows endpoint security.
- Firewall and antivirus compliance.
- Microsoft Defender integration.
- Group-based policy assignment.
- Device compliance monitoring.
- Conditional Access integration.

## 9. Future Improvements

- Document additional compliance requirements.
- Validate successful Conditional Access access from a compliant device.
- Test additional noncompliant device scenarios.
- Document remediation and compliance reporting.
