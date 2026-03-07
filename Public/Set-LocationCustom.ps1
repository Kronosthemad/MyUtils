


# Define the new custom 'cd' command
function Set-LocationCustom {
    <#
.SYNOPSIS
    Change Directory

.DESCRIPTION
    Changes the working directory like on linux

.PARAMETER Path
    The name of the person to greet. Defaults to '$HOME'.

.EXAMPLE
    cd .\Documents\
    Changes to the directory listed

.EXAMPLE
    cd
    Returns you to the home directory

.NOTES
    Author: Eli Weatherby
    Date: 2026-02-20
#>
[cmdletbinding()]
    Param(
	[string]$Path = $Home
    )
    Process {
	Set-Location -Path $Path
	Get-ChildItemCustom # This calls your 'ls' function below
    }
}
