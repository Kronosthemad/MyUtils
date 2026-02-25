# 'touch' equivalent to create new files
  function New-File {
      param([string]$Path)
          if(-not (Test-Path $Path)) {
                  New-Item -ItemType File -Path $Path -Force | Out-Null
          }
  }
 

