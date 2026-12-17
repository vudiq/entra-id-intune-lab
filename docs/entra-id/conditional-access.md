# Microsoft Entra ID – Conditional Access

## 1. Overview

This section documents the Conditional Access policies implemented in my Microsoft Entra ID lab environment.

The objective is to demonstrate identity-based access security through Multi-Factor Authentication (MFA) and geographical access restrictions.

## 2. Project Objectives

- Configure Conditional Access policies.
- Enforce Multi-Factor Authentication.
- Restrict access based on geographical location.
- Strengthen identity security.
- Understand Conditional Access policy evaluation.

## 3. Implemented Security Policies

| Policy | Configuration | Status |
|---|---|---|
| MFA enforcement | Require MFA | Enabled |
| Geographical restriction | Allow access from Bulgaria | Enabled |
| Device compliance | Not required | Not configured |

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

A compliant-device requirement has not yet been implemented.

This is identified as a future integration opportunity between Microsoft Entra ID Conditional Access and Microsoft Intune.

## 5. Security Considerations

- Apply least-privilege access principles.
- Maintain emergency access accounts with appropriate exclusions.
- Review geographical policy exclusions.
- Test policy changes before broad enforcement.
- Monitor sign-in logs and Conditional Access results.
- Consider VPN and trusted-location scenarios.

## 6. Screenshots

Screenshots documenting the configuration are stored in:

`../../screenshots/integration/`

## 7. Learning Outcomes

- Microsoft Entra Conditional Access administration.
- MFA enforcement.
- Geographical access restrictions.
- Identity-based security controls.
- Access policy evaluation and monitoring.

## 8. Future Improvements

- Implement Intune device compliance policies.
- Integrate device compliance with Conditional Access.
- Validate geographical restrictions using test scenarios.
- Review sign-in logs and policy evaluation results.
