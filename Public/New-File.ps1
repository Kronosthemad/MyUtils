# 'touch' equivalent to create new files
  function New-File {
      <#
      .SYNOPSIS
      makes empty files

      .DESCRIPTION
      This is just a wraper around new-item to work like touch from linux

      .PARAMETER Path
      This is the path to the file you want to make

      .EXAMPLE
      New-File test.txt

      .NOTES
      this is for making an alias to for touch but it is a powershell base so it does it the windows way
      #>

      [CmdletBinding()]
      Param(
	  [string]$Path
      )
      Process {
          if(-not (Test-Path $Path)) {
                  New-Item -ItemType File -Path $Path -Force | Out-Null
          }
      }
  }
 

