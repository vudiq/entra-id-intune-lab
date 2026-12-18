# Microsoft Graph PowerShell Automation

## Overview

This directory contains Microsoft Graph PowerShell scripts and command examples for administering Microsoft Entra ID and Microsoft 365 environments.

The collection focuses on identity lifecycle management, group administration, license management, and Microsoft Graph authentication.

## Repository Structure

| Directory | Description |
|---|---|
| `user-management/` | Individual and bulk user creation and deletion examples. |
| `group-management/` | Microsoft 365 group administration commands. |
| `license-management/` | License discovery and assignment examples. |
| `setup/` | Microsoft Graph installation and authentication instructions. |

## Included Automation

### User Management
- Interactive bulk user creation using CSV input.
- Interactive bulk user deletion using CSV input.
- Individual user creation and deletion examples.
- Basic bulk user management commands.

### Group Management
- Microsoft 365 group creation and management.
- Group membership administration examples.

### License Management
- Microsoft 365 license SKU discovery.
- License assignment examples.

### Microsoft Graph Setup
- Microsoft Graph PowerShell module installation.
- Authentication to a Microsoft Entra ID tenant using a Tenant ID.

## Technologies

- PowerShell
- Microsoft Graph PowerShell SDK
- Microsoft Entra ID
- Microsoft 365
- CSV data handling

## Security Considerations

- Use appropriate Microsoft Graph permissions.
- Avoid storing passwords, access tokens, client secrets, or other credentials in scripts.
- Review user and group targets before performing administrative operations.
- Use confirmation prompts before destructive actions.
- Test scripts in a development environment before using them in production.

## Notes

This directory contains a combination of interactive PowerShell scripts and command-reference examples.

Not every file is a standalone automation solution. Some files are intended as learning references and examples of Microsoft Graph administrative operations.

## Disclaimer

These scripts and examples are intended for educational and lab purposes. Always review the code, permissions, and target resources before executing administrative operations.
