function Test-CommandExists {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Name
    )

    # Get-Command looks for the .exe or alias in your PATH
    if (Get-Command $Name -ErrorAction SilentlyContinue) {
        return $true
    }
    else {
        return $false
    }
}
