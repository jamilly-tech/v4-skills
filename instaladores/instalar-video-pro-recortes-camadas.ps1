$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-recortes-camadas\SKILL.md'] = 'H4sIAAAAAAAC/21TS27VQBDc+xQtZQPSsyU+q7eLQIhsIITPgl3b004GeaadHvspyopDcACesoiCxIoj+CachO4ZPwJSVrZnuqurq8p1XVcRA21h5x1xPQrXQh3LRKnuMKDDVDlKnfhx8hy3cLbeAsF6D44hLHcT6/PT8lNh4FQYTo4b+JgIRhSEjsPIAiOlxAhlgvbaOUx0NXECnGTZG+zyHXqhOBFE1nGBbfAml+IwXlg7DlqXfOyEo8emqnWN6ughbr+/fvuflNYdwXG0Kkcrr6qGE6cTfe8vZwKGXeloUfkT4Ipmi6b5C/mJC3HBmHS95UfsMgt4wbH3ErQpXs7oRJWNE2/AzYLL7XKjr/2Y/uWulZPoCGUzYzKM90Zg9CMNPqoE2gSjUCLZoRQBNqZpJpYvTCkcJpKIk98pkurjUwNvrNXHXS4Iqm2nTjR5/7fiKIDpc/D4SXOQicWf+6gKP+rn6Phx9bSBD2bRwSEVovhYPWvg9CFHV5aHJa8P5wwZsnqu5Cwz+ysfGOYANFBW6t77TPOMzkW51fDK2nThNZr2pFY3SBRGUw8CpYDFkJ4lFLEb+Mw61eqWXzoG88amM6jNrcZSMXuz03TPcgk5U/RCpRZOZl02YBJW8aCjuOzFH071p9DDxMGgUCw+moPBYtthS8M9bMeteAEeLjhtoFUwMEtuODv+GgcuiBa31HEsyYR2mGWrb6KWUJ3yoquPwDOE2WE5zTFOvmydpXt3XFkYycYWMhswonm+hZEthoYQl1vM/8IwX4P9pL3FtoGXRRq7+Tt0udPPkaIrkQeNhcVua1bj4K+pqf4ANETNO1IEAAA='
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-recortes-camadas. Abra uma nova sessao do Claude para usar /video-pro-recortes-camadas'
