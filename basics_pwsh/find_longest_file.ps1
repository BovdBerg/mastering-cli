Get-ChildItem -Path "/workspaces/mastering-cli" -File -Recurse |
    Select-Object @{Name="Name";Expression={$_.FullName}}, @{Name="LineCount";Expression={(Get-Content $_.FullName | Measure-Object -Line).Lines}} |
    Sort-Object LineCount -Descending |
    Select-Object -First 5
