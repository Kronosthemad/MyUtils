

function Get-ChilditemCustom {
	eza -l -A --group-directories-first -h --tree --level 1 --git --classify --icons always --hyperlink --mounts --classify
}
if (Test-Path Alias:ls) {
	Remove-Item Alias:ls -Force
}
Set-Alias -Name ls -Value Get-ChildItemCustom
