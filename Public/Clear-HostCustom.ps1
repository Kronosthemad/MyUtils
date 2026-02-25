

# Define the new custom 'cls' command
function Clear-HostCustom {
    Clear-Host
    if (Test-CommandExists "fastfetch") {
        fastfetch
    }
}
