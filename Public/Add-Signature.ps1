function Add-Signature {
<#
.SYNOPSIS
    Signs a file

.DESCRIPTION
    Changes the working directory like on linux

.PARAMETER File
    The name of flie you want to sign it is mandatory

.EXAMPLE
    Add-Signature File.ps1
    Signs File.ps1
#>
    [CmdletBinding()]
    param(
	 [Parameter(Mandatory=$true)]
	 [string] $File
	)
    $cert = Get-ChildItem Cert:\CurrentUser\My -CodeSigningCert | Select-Object -First 1

    Set-AuthenticodeSignature -FilePath $File -Certificate $cert
}
