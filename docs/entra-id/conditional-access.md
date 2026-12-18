# Microsoft Entra ID – Conditional Access

## 1. Overview

This section documents the Conditional Access policies implemented in my Microsoft Entra ID lab environment.

The objective is to demonstrate identity-based access security through Multi-Factor Authentication (MFA), geographical access restrictions and device compliance enforcement using Microsoft Intune.

## 2. Project Objectives

- Configure Conditional Access policies.
- Enforce Multi-Factor Authentication.
- Restrict access based on geographical location.
- Integrate Microsoft Intune device compliance with Conditional Access.
- Strengthen identity security.
- Understand Conditional Access policy evaluation.

## 3. Implemented Security Policies

| Policy | Configuration | Status |
|---|---|---|
| MFA enforcement | Require MFA | Enabled |
| Geographical restriction | Allow access from Bulgaria | Enabled |
| Device compliance | Require compliant device for dedicated test account | Enabled |

## 4. Policy Details

### 4.1 Multi-Factor Authentication

Conditional Access is configured to require MFA.

This provides an additional authentication layer and helps protect organizational identities against compromised credentials.

### 4.2 Geographical Access Restriction

A geographical Conditional Access policy has been configured to allow access only from Bulgaria.

The policy uses location-based conditions to restrict access based on the detected sign-in location.

**Security objective:**
- Allow access from Bulgaria.
- Restrict access from locations outside Bulgaria.

Location-based access controls are not absolute protection because location detection can be affected by VPNs, proxies and IP address accuracy.

### 4.3 Device Compliance

A separate Conditional Access policy was created to require devices to be marked as compliant by Microsoft Intune.

**Policy configuration:**
- **Policy name:** CA - Require Intune Compliant Device - Test
- **Users:** Dedicated test account
- **Target resources:** All cloud apps
- **Grant control:** Require device to be marked as compliant
- **Policy state:** Enabled

The policy was initially evaluated in Report-only mode and subsequently enabled for controlled testing.

**Test result:**

A sign-in attempt from an unmanaged/noncompliant device was blocked.

Microsoft Entra ID sign-in logs confirmed that the device compliance policy evaluated the sign-in and returned a failure.

The policy is currently scoped to a dedicated test account rather than broadly applied to all users.

## 5. Security Considerations

- Apply least-privilege access principles.
- Maintain emergency access accounts with appropriate exclusions.
- Review geographical policy exclusions.
- Keep the device compliance test policy scoped to the dedicated test account until broader testing is complete.
- Test policy changes before broad enforcement.
- Monitor sign-in logs and Conditional Access results.
- Consider VPN and trusted-location scenarios.
- Validate compliant-device access before expanding enforcement.

## 6. Screenshots

Screenshots documenting the configuration are stored in:

`../../screenshots/integration/`

## 7. Learning Outcomes

- Microsoft Entra Conditional Access administration.
- MFA enforcement.
- Geographical access restrictions.
- Device compliance integration with Microsoft Intune.
- Identity-based security controls.
- Access policy evaluation and monitoring.

## 8. Future Improvements

- Validate successful access from a compliant device.
- Validate geographical restrictions using test scenarios.
- Review sign-in logs and policy evaluation results.
- Evaluate broader device compliance enforcement after controlled testing.
