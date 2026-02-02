# Verification script to ensure all 10 users were created successfully
$Users = @("alice.v", "bob.m", "charlie.d", "diana.p", "evan.w", "fiona.g", "george.c", "hannah.a", "ian.w", "julia.l")
$Domain = "johnsmithcox.onmicrosoft.com"

foreach ($User in $Users) {
    $UPN = "$User@$Domain"
    Write-Host "Checking status for $UPN..." -ForegroundColor Cyan
    # This command simply checks if the user exists without needing full ReadWrite scopes
    Get-MgUser -UserId $UPN | Select-Object DisplayName, JobTitle, Department, AccountEnabled
}