

function Get-Hello {
    <#
.SYNOPSIS
    Generates a friendly greeting for a user.

.DESCRIPTION
    The Get-Hello function takes a name as input and returns a string greeting. 
    It also logs the activity using an internal private helper function.

.PARAMETER Name
    The name of the person to greet. Defaults to 'User'.

.EXAMPLE
    Get-Hello -Name "Gemini"
    # Returns: Hello, Gemini!

.NOTES
    Author: Eli Weatherby
    Date: 2026-02-20
#>
    [CmdletBinding()]
    param([string]$Name = "User")

    # Call the private helper
    Write-ModuleLog -Message "Generating greeting for $Name" -Level "Info"

    if ($null -eq $Name -or $Name -eq "") {
        Write-ModuleLog -Message "Empty name provided!" -Level "Warning"
    }

    Write-Output "Hello, $Name!"
}
