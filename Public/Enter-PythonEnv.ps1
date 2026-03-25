function Enter-PythonEnv {
    if (Test-Path 'C:\Users\kronos\PythonEnv\Scripts\activate.ps1') {
        . 'C:\Users\kronos\PythonEnv\Scripts\activate.ps1'
        Write-Host "PythonEnv Active"
    } else { 
        Write-Host "PythonEnv Failed to Activate"
    }    
}

