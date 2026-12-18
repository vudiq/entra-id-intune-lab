
$ErrorActionPreference = "Stop"

try {
# ============================================
# Microsoft Entra ID - Bulk User Deletion
# With CSV Preview and Double Confirmation
# ============================================

Add-Type -AssemblyName System.Windows.Forms

Clear-Host

Write-Host "============================================" -ForegroundColor Red
Write-Host " Microsoft Entra ID - Bulk User Deletion" -ForegroundColor Red
Write-Host "============================================" -ForegroundColor Red

# 1. Tenant ID
$TenantId = Read-Host "`nEnter your Microsoft Entra Tenant ID"

if ([string]::IsNullOrWhiteSpace($TenantId)) {
    throw "Tenant ID cannot be empty."
}

# Validate GUID format
$ParsedTenantId = [guid]::Empty

if (-not [guid]::TryParse($TenantId, [ref]$ParsedTenantId)) {
    throw "Invalid Tenant ID format."
}

# 2. Select CSV file
Write-Host "`nSelect your users.csv file..." -ForegroundColor Yellow

$FileDialog = New-Object System.Windows.Forms.OpenFileDialog
$FileDialog.Title = "Select Users CSV File"
$FileDialog.Filter = "CSV Files (*.csv)|*.csv"
$FileDialog.Multiselect = $false

if ($FileDialog.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) {
    Write-Host "No file selected. Exiting." -ForegroundColor Yellow
    exit
}

$CsvPath = $FileDialog.FileName

# 3. Import CSV
try {
    $Users = @(Import-Csv -Path $CsvPath -ErrorAction Stop)
}
catch {
    throw "Unable to read CSV: $_"
}

if ($Users.Count -eq 0) {
    throw "CSV contains no users."
}

# 4. Validate headers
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

# 5. Validate rows
$InvalidUsers = @(
    $Users | Where-Object {
        [string]::IsNullOrWhiteSpace($_.UserPrincipalName)
    }
)

if ($InvalidUsers.Count -gt 0) {
    throw "CSV contains rows with missing UserPrincipalName."
}

# Normalize UPNs and check duplicates
$Users = @(
    $Users | ForEach-Object {
        $_.UserPrincipalName = $_.UserPrincipalName.Trim()
        $_
    }
)

$DuplicateUPNs = @(
    $Users |
    Group-Object { $_.UserPrincipalName.ToLowerInvariant() } |
    Where-Object { $_.Count -gt 1 }
)

if ($DuplicateUPNs.Count -gt 0) {
    Write-Host "`nDuplicate UPNs detected:" -ForegroundColor Red

    $DuplicateUPNs | ForEach-Object {
        Write-Host $_.Name -ForegroundColor Red
    }

    throw "Remove duplicate users before continuing."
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

# 8. Preview users
Clear-Host

Write-Host "============================================" -ForegroundColor Red
Write-Host "          USER DELETION PREVIEW" -ForegroundColor Red
Write-Host "============================================" -ForegroundColor Red

Write-Host "`nConnected Tenant: $TenantId" -ForegroundColor Yellow
Write-Host "CSV File: $CsvPath" -ForegroundColor Yellow
Write-Host "Total accounts selected: $($Users.Count)" -ForegroundColor Red

Write-Host "`nThe following accounts will be deleted:" -ForegroundColor Yellow

$Users |
    Select-Object DisplayName, MailNickname, UserPrincipalName |
    Format-Table -AutoSize -Wrap |
    Out-Host

Write-Host "============================================" -ForegroundColor Red
Write-Host "WARNING: THIS OPERATION DELETES USER ACCOUNTS" -ForegroundColor Red
Write-Host "Deleted users are moved to the deleted users" -ForegroundColor Yellow
Write-Host "area in Microsoft Entra ID." -ForegroundColor Yellow
Write-Host "============================================" -ForegroundColor Red

# 9. First confirmation
$Confirmation = Read-Host "`nDo you want to proceed? (Y/N)"

if ($Confirmation -notmatch '^(Y|YES)$') {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
    Disconnect-MgGraph
    exit
}

# 10. Final confirmation
Write-Host "`nFINAL CONFIRMATION" -ForegroundColor Red
Write-Host "Tenant: $TenantId"
Write-Host "Accounts to delete: $($Users.Count)"

$FinalConfirmation = Read-Host "Type DELETE to permanently initiate deletion"

if ($FinalConfirmation -cne "DELETE") {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
    Disconnect-MgGraph
    exit
}

# 11. Delete users
$SuccessCount = 0
$FailedCount = 0
$Results = @()

foreach ($User in $Users) {

    try {
        Remove-MgUser `
            -UserId $User.UserPrincipalName `
            -ErrorAction Stop

        Write-Host "[DELETED] $($User.UserPrincipalName)" -ForegroundColor Green

        $SuccessCount++

        $Results += [PSCustomObject]@{
            DisplayName = $User.DisplayName
            UserPrincipalName = $User.UserPrincipalName
            Status = "Deleted"
            Error = ""
        }
    }
    catch {
        Write-Host "[FAILED] $($User.UserPrincipalName)" -ForegroundColor Red
        Write-Host $_.Exception.Message -ForegroundColor DarkRed

        $FailedCount++

        $Results += [PSCustomObject]@{
            DisplayName = $User.DisplayName
            UserPrincipalName = $User.UserPrincipalName
            Status = "Failed"
            Error = $_.Exception.Message
        }
    }
}

# 12. Export report
$ReportPath = Join-Path (Split-Path $CsvPath) "UserDeletionReport.csv"

$Results | Export-Csv -Path $ReportPath -NoTypeInformation

# 13. Summary
Write-Host "`n============================================" -ForegroundColor Cyan
Write-Host "          DELETION SUMMARY" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan

Write-Host "Total:   $($Users.Count)"
Write-Host "Deleted: $SuccessCount" -ForegroundColor Green
Write-Host "Failed:  $FailedCount" -ForegroundColor Red

Write-Host "`nReport saved to: $ReportPath" -ForegroundColor Green

# 14. Disconnect
Disconnect-MgGraph

Write-Host "`nDeletion process completed!" -ForegroundColor Cyan

}
catch {
    Write-Host "`n==================================" -ForegroundColor Red
    Write-Host " SCRIPT ERROR" -ForegroundColor Red
    Write-Host "==================================" -ForegroundColor Red

    Write-Host $_.Exception.Message -ForegroundColor Yellow
    Write-Host $_.ScriptStackTrace -ForegroundColor DarkGray

}
finally {
    Write-Host "`nPress ENTER to close this window..." -ForegroundColor Cyan
    Read-Host
}
