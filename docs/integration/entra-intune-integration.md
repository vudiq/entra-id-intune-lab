# Microsoft Entra ID + Microsoft Intune Integration

## 1. Overview

This project demonstrates the relationship between Microsoft Entra ID and Microsoft Intune in a cloud-managed Windows environment.

Microsoft Entra ID provides identity and access management, while Microsoft Intune provides centralized endpoint management and device compliance evaluation.

## 2. Architecture Components

| Component | Responsibility |
|---|---|
| Microsoft Entra ID | Identity and access management |
| Conditional Access | Access control and security |
| Microsoft Intune | Endpoint management |
| Windows Autopilot | Automated device provisioning |
| Compliance policies | Device security evaluation |
| Configuration profiles | Centralized Windows configuration |

## 3. Implemented Integration

The lab demonstrates:

- Windows Autopilot provisioning.
- Microsoft Entra ID join.
- Microsoft Intune device enrollment.
- Group-based policy assignments.
- Device compliance evaluation.
- Centralized Windows configuration.
- Conditional Access MFA enforcement.
- Geographical access restrictions.

## 4. Security Configuration

Conditional Access currently includes:

- MFA enforcement.
- Geographical access restriction allowing Bulgaria.
- Device compliance requirement not yet configured.

Intune compliance policies evaluate Windows endpoint security requirements.

## 5. Current Results

- Successfully deployed a Windows device using Autopilot.
- Device joined to Microsoft Entra ID.
- Device enrolled into Microsoft Intune.
- Device reports compliant status.
- Configuration profiles successfully deployed.

## 6. Future Improvements

- Require compliant devices through Conditional Access.
- Test access from compliant and noncompliant devices.
- Validate Conditional Access sign-in results.
- Expand endpoint security monitoring.
- Document the complete device provisioning lifecycle.

## 7. Conclusion

This lab demonstrates practical experience with Microsoft cloud identity management, automated Windows provisioning, endpoint configuration, device compliance and identity-based security.
