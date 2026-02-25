function Update-Module {
    <#
    .SYNOPSIS
        Reloads the MyUtils module to apply changes.
    #>
    Write-Host "Reloading MyUtils..." -ForegroundColor Cyan
    Import-Module MyUtils -Force
}
Set-Alias -Name "reload" -Value "Update-Module"
