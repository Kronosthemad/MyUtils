function Invoke-ProjectBuild {
    <#
    .SYNOPSIS
        Builds a project using a specified build system.
    .PARAMETER BuildSystem
        The tool to use: 'Dotnet', 'G++', 'Make', or 'CMake'. Defaults to 'Dotnet'.
    .PARAMETER Path
        The directory containing the source code. Defaults to current directory.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Position = 0)]
        [ValidateSet("G++", "Make", "CMake", "Dotnet")]
        [string]$BuildSystem = "Dotnet",

        [Parameter(Position = 1)]
        [string]$Path = "."
    )

    # 1. Verify the tool exists using your private helper
    if (-not (Test-CommandExists $BuildSystem)) {
        Write-Error "The build system '$BuildSystem' was not found in your PATH."
        return
    }

    Write-Host "--- Starting Build using $BuildSystem ---" -ForegroundColor Cyan

    # 2. Invoke the appropriate logic
    switch ($BuildSystem) {
	    "Dotnet" {
	        & dotnet build $Path
	    }
        "G++" {
            # Simple compile for your C++ RPG or SFML game
            # You can adapt this to find all .cpp files automatically
            & g++ "$Path/*.cpp" -o "$Path/game.out"
        }
        "Make" {
            & make -C $Path
        }
        "CMake" {
            # Standard CMake workflow: create build dir, config, then build
            if (-not (Test-Path "$Path/build")) { New-Item -ItemType Directory -Path "$Path/build" }
            & cmake -S $Path -B "$Path/build"
            & cmake --build "$Path/build"
        }
    }

    if ($LASTEXITCODE -eq 0) {
        Write-Host "Build Successful!" -ForegroundColor Green
    } else {
        Write-Error "Build failed with exit code $LASTEXITCODE."
    }
}
