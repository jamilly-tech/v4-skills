$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-tipografia\SKILL.md'] = 'H4sIAAAAAAAC/21TTWsUQRC9768oCILC7oAgIrkFNSAYDebjXpnu3ZRMd43VPUvMyR/hDzDkIB5yCl68zj/xl/hqdrMieNnt6a56/d6r14vFYpY5xX1aS4i66E0XVXpdGS+FZyGW1qSvonmfTnf71Eoef1RpmYJSwlLxfz7eAYKOTenNQUNnJVLPhmITNqrjXR06LRSpxquKBWdJHLBoNdGlRGP7NAA8K32ISf3SORXJrWmW610l05I7bmYLUJ/t/Z/V7y9f/6WDyj06kVJj4tmCzpKjpPGuQ9tG73iz9M5O2phb4cBzJ5LGmytJCplSqI9FS7Nt70FibW5Aksy5QqwaoZmhcHB8YzjQDlZRFIl7FZ3TUmJH4zda67UjHXMXcb6UK5761xPphs7ZBEZx4nyJrpirgRKQ4UCvRcbv4y32M35JKZYqnTaTyCNdS0K9Av0ADkfSnlsJHOKcdq1AwmghYbI0aYD7W8wSU2/g68OrYj5hSAEO14E7ejyU+HIwwxWHvj0ngXjrteOKj9Kb5NUT13ZqnKfrfsbiDrwA5tPnG7DNKCNjvCsqA69jQycx0YUOuQW3K16BUVDHeed8p7AgRRoYySkE2+Av7g6C5IKYa45e/h5ythYAp+98qorrcDz+CrpP7eTk1lEEAtMij9t66+DbKHUwj8kR2wrnrswgHXlxFq7l2aOGDtXHzzTeWJw2L7RutMI79PBSLXlQJ2XbvBQa72053paGTv0ZUHYO3Wb6INMr7EAS5UHOwY4qBrF9RFCDZ4EHO7mIbcgtCEvvMpfRBKXhb0T9vQTeiHsNsLji2UlV+3yhbGHCcIQWKfBXWV0C7hjvg6yQxVcR0S3zh8F5lqeaiKWf+M7kKX8cipP+A0auJFtVBAAA'
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-tipografia. Abra uma nova sessao do Claude para usar /video-pro-tipografia'
