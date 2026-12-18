
# ============================================
# Microsoft Entra ID - Bulk User Creation
# With CSV Preview and Confirmation
# ============================================

Add-Type -AssemblyName System.Windows.Forms

Clear-Host

Write-Host "============================================" -ForegroundColor Cyan
Write-Host " Microsoft Entra ID - Bulk User Creation" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

# 1. Tenant ID
$TenantId = Read-Host "`nEnter your Microsoft Entra Tenant ID"

if ([string]::IsNullOrWhiteSpace($TenantId)) {
    throw "Tenant ID cannot be empty."
}

# 2. Default password
$SecurePassword = Read-Host "Enter default password for all users" -AsSecureString

if ($SecurePassword.Length -eq 0) {
    throw "Password cannot be empty."
}

# 3. Select CSV
Write-Host "`nSelect your users.csv file..." -ForegroundColor Yellow

$FileDialog = New-Object System.Windows.Forms.OpenFileDialog
$FileDialog.Title = "Select Users CSV File"
$FileDialog.Filter = "CSV Files (*.csv)|*.csv"
$FileDialog.Multiselect = $false

if ($FileDialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) {
    Write-Host "No file selected. Exiting." -ForegroundColor Red
    exit
}

$CsvPath = $FileDialog.FileName

# 4. Import and validate CSV
try {
    $Users = @(Import-Csv -Path $CsvPath -ErrorAction Stop)
}
catch {
    throw "Unable to read CSV: $_"
}

if ($Users.Count -eq 0) {
    throw "CSV contains no users."
}

$RequiredHeaders = @(
    "DisplayName",
    "MailNickname",
    "UserPrincipalName"
)

$ActualHeaders = @($Users[0].PSObject.Properties.Name)

foreach ($Header in $RequiredHeaders) {
    if ($Header -notin $ActualHeaders) {
        throw "Missing required CSV header: $Header"
    }
}

# Check for empty fields
$InvalidUsers = @(
    $Users | Where-Object {
        [string]::IsNullOrWhiteSpace($_.DisplayName) -or
        [string]::IsNullOrWhiteSpace($_.MailNickname) -or
        [string]::IsNullOrWhiteSpace($_.UserPrincipalName)
    }
)

if ($InvalidUsers.Count -gt 0) {
    throw "CSV contains $($InvalidUsers.Count) row(s) with missing required values."
}

# Check duplicate UPNs
$DuplicateUPNs = @(
    $Users |
    Group-Object { $_.UserPrincipalName.Trim().ToLowerInvariant() } |
    Where-Object { $_.Count -gt 1 }
)

if ($DuplicateUPNs.Count -gt 0) {
    Write-Host "`nDuplicate UPNs detected:" -ForegroundColor Red
    $DuplicateUPNs | ForEach-Object {
        Write-Host $_.Name -ForegroundColor Red
    }
    throw "Please remove duplicate users from the CSV."
}

# 5. DISPLAY PREVIEW
Clear-Host

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "             USER CREATION PREVIEW" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Write-Host "`nTenant ID: $TenantId" -ForegroundColor Yellow
Write-Host "CSV File:  $CsvPath" -ForegroundColor Yellow
Write-Host "Total Users: $($Users.Count)" -ForegroundColor Green

Write-Host "`nUsers to be created:" -ForegroundColor Cyan

$Users |
    Select-Object DisplayName, MailNickname, UserPrincipalName |
    Format-Table -AutoSize -Wrap |
    Out-Host

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "IMPORTANT: Review the users above carefully." -ForegroundColor Yellow
Write-Host "All users will receive the same initial password." -ForegroundColor Yellow
Write-Host "They must change it at their next sign-in." -ForegroundColor Yellow
Write-Host "============================================" -ForegroundColor Cyan

$PreviewConfirmation = Read-Host "`nDo you want to proceed to authentication? (Y/N)"

if ($PreviewConfirmation -notmatch '^(Y|YES)$') {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
    exit
}

# 6. Install Microsoft Graph if necessary
if (-not (Get-Module -ListAvailable -Name Microsoft.Graph.Authentication)) {
    Write-Host "`nInstalling Microsoft Graph..." -ForegroundColor Yellow
    Install-Module Microsoft.Graph -Scope CurrentUser -Repository PSGallery -Force
}

Import-Module Microsoft.Graph.Authentication

# 7. Connect to Graph
$Scopes = @(
    "User.ReadWrite.All",
    "Group.ReadWrite.All"
)

Write-Host "`nConnecting to Microsoft Graph..." -ForegroundColor Yellow

try {
    Connect-MgGraph -TenantId $TenantId -Scopes $Scopes -NoWelcome -ErrorAction Stop
}
catch {
    throw "Authentication failed: $_"
}

# 8. Password profile
$BSTR = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecurePassword)

try {
    $Password = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($BSTR)
}
finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($BSTR)
}

$PasswordProfile = @{
    Password = $Password
    ForceChangePasswordNextSignIn = $true
}

# Clear password variables where possible
$Password = $null
$SecurePassword = $null

# 9. Final confirmation
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host " FINAL CONFIRMATION" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Write-Host "Tenant: $TenantId"
Write-Host "Users to create: $($Users.Count)"
Write-Host "Graph connection: Established" -ForegroundColor Green

$FinalConfirmation = Read-Host "`nType CREATE to create all users"

if ($FinalConfirmation -cne "CREATE") {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
    $PasswordProfile = $null
    Disconnect-MgGraph
    exit
}

# 10. Create users
$SuccessCount = 0
$FailedCount = 0
$Results = @()

foreach ($User in $Users) {

    try {
        New-MgUser `
            -AccountEnabled:$true `
            -DisplayName $User.DisplayName `
            -MailNickname $User.MailNickname `
            -UserPrincipalName $User.UserPrincipalName `
            -PasswordProfile $PasswordProfile `
            -ErrorAction Stop | Out-Null

        Write-Host "[SUCCESS] $($User.UserPrincipalName)" -ForegroundColor Green

        $SuccessCount++

        $Results += [PSCustomObject]@{
            UserPrincipalName = $User.UserPrincipalName
            Status = "Success"
            Error = ""
        }
    }
    catch {
        Write-Host "[FAILED] $($User.UserPrincipalName)" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor DarkRed

        $FailedCount++

        $Results += [PSCustomObject]@{
            UserPrincipalName = $User.UserPrincipalName
            Status = "Failed"
            Error = $_.Exception.Message
        }
    }
}

# 11. Export report
$ReportPath = Join-Path (Split-Path $CsvPath) "UserCreationReport.csv"

$Results | Export-Csv -Path $ReportPath -NoTypeInformation

# 12. Summary
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "           CREATION SUMMARY" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Write-Host "Total:      $($Users.Count)"
Write-Host "Successful: $SuccessCount" -ForegroundColor Green
Write-Host "Failed:     $FailedCount" -ForegroundColor Red

Write-Host "`nReport saved to: $ReportPath" -ForegroundColor Green

# Cleanup
$PasswordProfile = $null
$SecurePassword = $null

Disconnect-MgGraph

Write-Host "`nProcess completed!" -ForegroundColor Cyan
