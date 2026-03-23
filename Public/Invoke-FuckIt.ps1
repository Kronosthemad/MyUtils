function Invoke-FuckIt {
    <#
    .SYNOPSIS
    clear the screen and return to your home directory

    .DESCRIPTION
    This is a command to get out of a project or any other folder and give you a clean terminal to start something else.


    .EXAMPLE
    Invoke-FuckIt

    .NOTES
    It is named the way it is for the times that things are not working but i use it more to just get to my home directory
    #>
[cmdletbinding()]
    Param (
	
    )
    Process {
	Set-LocationCustom
	try {
		deactivate
	} catch { }
	Clear-HostCustom
    }
}
