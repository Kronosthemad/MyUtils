

# Define the new custom 'cls' command
function Clear-HostCustom {
<#
    .SYNOPSIS
    Brief description

    .DESCRIPTION
    Longer description

    .EXAMPLE
    Clear-HostCustom

    #>
[cmdletbinding()]
    Param (
	
    )
    Process {
	Clear-Host
	if (Test-CommandExists "fastfetch") {
            fastfetch
	}
    }
}
