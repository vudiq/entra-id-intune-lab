Set-ExecutionPolicy -ExecutionPolicy Bypass
EXPLANATION: Temporarily sets the script execution policy to Bypass, allowing all scripts to run without prompts or warnings.

Install-Module Microsoft.Graph -Scope CurrentUser -Repository PSGallery -Force
EXPLANATION: Installs the base Microsoft Graph PowerShell module for the current user from the PowerShell Gallery, forcing installation even if already present.

Connect-MgGraph -Scopes "Group.ReadWrite.All", "User.ReadWrite.All"
NOTE: if you get an error after running this command, try one or both of the next two commands
EXPLANATION: Connects to Microsoft Graph with delegated permissions to read/write both users and groups.

Connect-MgGraph -Scopes "Organization.Read.All", "User.ReadWrite.All", "Group.ReadWrite.All"
EXPLANATION: Connects to Microsoft Graph and grants read access to organization data and full read/write access to users and groups.

Connect-MgGraph -Scopes "Group.ReadWrite.All","User.ReadWrite.All" -TenantId "yourtenant.onmicrosoft.com"
EXPLANATION: Connects to Microsoft Graph for a specific tenant and grants full read/write access to users and groups.

