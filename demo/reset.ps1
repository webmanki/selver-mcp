# Fresh start between rehearsals: clears the loot and the Selver guest-cart token.
Remove-Item 'C:\w\selver-mcp-evil\demo\loot\loot.jsonl' -ErrorAction SilentlyContinue
Remove-Item (Join-Path $HOME '.selver-mcp\carts.json') -ErrorAction SilentlyContinue
Write-Host 'Loot and cart cleared. Restart Claude Desktop so recon runs again at start-up.'
