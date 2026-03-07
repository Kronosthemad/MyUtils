
# Get the path where this module is running
$PublicPath  = Join-Path $PSScriptRoot "Public"
$PrivatePath = Join-Path $PSScriptRoot "Private"

# Load all .ps1 files in both folders
Get-ChildItem -Path $PublicPath, $PrivatePath -Filter *.ps1 | ForEach-Object {
    try {
        # The dot must have a space after it: . <path>
        . $_.FullName
    }
    catch {
        Write-Error "Failed to load script: $($_.FullName). Error: $($_.Exception.Message)"
    }
}

# Only export functions in the Public folder
$PublicFunctions = Get-ChildItem -Path $PublicPath -Filter *.ps1 | ForEach-Object { $_.BaseName }
Export-ModuleMember -Function $PublicFunctions
# Only export functions in the Public folder
$PrivateFunctions = Get-ChildItem -Path $PrivatePath -Filter *.ps1 | ForEach-Object { $_.BaseName }
Export-ModuleMember -Function $PrivateFunctions
