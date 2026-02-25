function Invoke-Game {
    <#
    .SYNOPSIS
        Compiles and immediately launches the game project.
    .DESCRIPTION
        This function calls Invoke-ProjectBuild. If the build succeeds (Exit Code 0), 
        it searches for the executable and runs it.
    .PARAMETER BuildSystem
        The build tool to use (G++, Make, CMake).
    .PARAMETER GamePath
        The directory of the project.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Position = 0)]
        [ValidateSet("G++", "Make", "CMake")]
        [string]$BuildSystem = "G++",

        [Parameter(Position = 1)]
        [string]$GamePath = "."
    )

    # 1. Call your existing build function
    # We use -ErrorAction Stop to catch major issues
    Invoke-ProjectBuild -BuildSystem $BuildSystem -Path $GamePath

    # 2. Check if the last command (the build) succeeded
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Build successful. Launching game..." -ForegroundColor Magenta
        
        # Determine the executable name based on the build system
        $ExeName = if ($BuildSystem -eq "G++") { "game.out" } else { "game" }
        $ExePath = Join-Path $GamePath $ExeName

        if (Test-Path $ExePath) {
            # Start the game
            # Using & (call operator) works for CLI games; 
            # Use 'Start-Process' if it's a graphical SFML window you want to spawn separately.
            & $ExePath
        }
        else {
            Write-Error "Could not find executable at $ExePath"
        }
    }
    else {
        Write-Host "Game launch aborted due to build errors." -ForegroundColor Yellow
    }
}
