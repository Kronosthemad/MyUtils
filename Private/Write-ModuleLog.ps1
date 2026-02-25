function Write-ModuleLog {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Message,
        
        [ValidateSet("Info", "Warning", "Error")]
        [string]$Level = "Info"
    )

    $Timestamp = Get-Date -Format "HH:mm:ss"
    $FullMessage = "[$Timestamp] [$Level] MyUtils: $Message"

    switch ($Level) {
        "Error"   { Write-Error $FullMessage }
        "Warning" { Write-Warning $FullMessage }
        Default   { Write-Verbose $FullMessage } # Only shows if -Verbose is used
    }
}
