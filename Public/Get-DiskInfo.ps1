function Get-DiskInfo{
	[CmdletBinding()]
	param(
	[string[]]$Computername = "localhost"
	)
	Get-Wmiobject -computername $Computername -class win32_logicaldisk -filter "Device='c:'"
}
