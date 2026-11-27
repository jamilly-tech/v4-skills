$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-cortes-ritmo\SKILL.md'] = 'H4sIAAAAAAAC/21TvW7UQBDu/RQjpQHpbJIjNNeFiIICFJFAP7HHyUjeHTNrWxEVD8ELRBRRkFLxCH4TnoSZtU8nIpq7tT0/39+WZVlEDLSDiRuSslcpa9GBUqk8BCkaSrVyP7DEHZznL0CQv0EjEObHQez/y/xk7XChAu/PKvicCHpUBKWBFdUexoTWeVdTSjzZsSEYA8KN4oTzw/xToMUOG4Qo8ImC+EZIFKyQ72wCwiTfAHXglmvGripKw14cPQf15/uPf9FYzZEffbMUJ5U1xNZAQTPqsnkDbZ82IMoUhxUMwXw/NpxJon4deZKq2FZwpXiN3S1BkmslGBSjC7Q01RJg4EBpwNAn6MWJdzgpVnBpVKjDDfQ0PyDICDdkAwiCj/dJVN9KAo416SCpKl5XcNYrJQPlWllhjy7b4g9g9F975tB3FBy67qx9fqrZKXHYHCj6HpN0kjzAZc6OgPndi8GtilODOP8+DCOr7IVtAwJa2epSleU8N63nR2VJRbkYYDUUzdbE3fwrGgLAmkPGe7w5fQOpgg+OON6u7062ZunxZnsMmYTx7Nn8MpUyPIuC7Srh4xhrXCh7MgKx7KOzSgvRetQSM+E6ZaUcyS2f75URjJCJbRFnTD72wnXVyfS/QzMr8zX060hPk1mkjccPczAzlkMyNwvKxTSYHzOgSzIjzb6cA4GBQp/BWrBubNKLQTm8pVaUXvnxrB1IX9qqfWnEnJ6Oo3vU1aOLkFySVg1jBr6Inaj2yQHNn+hc7b41nFpUz5avp5Z4kJ0VTdKZMieeuO06yM9h74bdUzd7TcTi7zuX6waLK7y2zC65fsaG/gN6n61VFhfxkMCWo9/avzjzyVByBAAA'
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-cortes-ritmo. Abra uma nova sessao do Claude para usar /video-pro-cortes-ritmo'
