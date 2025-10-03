Get-ChildItem -Path "/workspaces/mastering-cli" -File -Recurse |
    ForEach-Object {
        $_ | Add-Member -NotePropertyName LineCount -NotePropertyValue ((Get-Content $_.FullName | Measure-Object -Line).Lines) -Force
        $_
    } |
    Sort-Object LineCount -Descending |
    Select-Object -First 5 |
    Select-Object FullName, LineCount
