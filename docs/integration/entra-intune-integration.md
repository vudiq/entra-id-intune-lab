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
- Conditional Access enforcement based on Intune device compliance.

## 4. Security Configuration

Conditional Access includes:

- MFA enforcement.
- Geographical access restriction allowing Bulgaria.
- Device compliance requirement for a dedicated test account.

Intune compliance policies evaluate Windows endpoint security requirements. Conditional Access uses the device compliance state as an access control requirement.

## 5. Current Results

- Successfully deployed a Windows device using Autopilot.
- Device joined to Microsoft Entra ID.
- Device enrolled into Microsoft Intune.
- Device reports compliant status.
- Configuration profiles successfully deployed.
- Conditional Access policy enabled to require a compliant device.
- Unmanaged/noncompliant device access successfully blocked during testing.

## 6. Future Improvements

- Validate successful access from a compliant device.
- Expand endpoint security monitoring.
- Document the complete device provisioning lifecycle.
- Review Conditional Access policy scope before any broader deployment.

## 7. Conclusion

This lab demonstrates practical experience with Microsoft cloud identity management, automated Windows provisioning, endpoint configuration, device compliance and identity-based security.

## 8. Conditional Access Device Compliance Enforcement

### Overview

A Conditional Access policy was configured to require devices to be marked as compliant by Microsoft Intune before granting access to cloud resources.

The policy was initially tested in **Report-only** mode and subsequently enabled for controlled testing with a dedicated test account.

### Policy Configuration

- **Policy name:** CA - Require Intune Compliant Device - Test
- **Users:** Dedicated test account
- **Target resources:** All cloud apps
- **Grant control:** Require device to be marked as compliant
- **Policy state:** Enabled

### Validation and Testing

The policy was tested using a dedicated test account.

#### Test 1 – Compliant Device

The Windows device enrolled in Microsoft Intune successfully reported compliant status.

A successful Conditional Access sign-in from this compliant device has not yet been confirmed as part of this test.

**Status:** Further validation required.

#### Test 2 – Noncompliant / Unmanaged Device

A sign-in attempt was performed using the test account from a device that was not managed or marked as compliant in Intune.

**Result:** Access was blocked.

The Microsoft Entra ID sign-in logs confirmed that the policy `CA - Require Intune Compliant Device - Test` evaluated the sign-in and returned a failure.

### Results

The testing demonstrated that Microsoft Entra Conditional Access can use Microsoft Intune device compliance status as an access control requirement.

The policy successfully blocked access attempts from an unmanaged/noncompliant device.

### Evidence

Screenshots documenting the configuration and test results are available in:

`screenshots/integration/`

### Security Benefits

- Enforces device-based access control.
- Prevents access from unmanaged or noncompliant devices when the policy applies.
- Integrates Microsoft Entra ID Conditional Access with Microsoft Intune compliance evaluation.
- Strengthens organizational endpoint security.

### Notes

This implementation was validated using a dedicated test account. The policy scope should be reviewed before broader deployment, with emergency access accounts appropriately excluded and tested.

