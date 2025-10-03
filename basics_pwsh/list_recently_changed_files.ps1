Get-ChildItem -Path "/workspaces/mastering-cli" -File -Recurse |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 5 |
    Select-Object Name, LastWriteTime