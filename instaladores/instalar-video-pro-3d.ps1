$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-3d\SKILL.md'] = 'H4sIAAAAAAAC/2VTzWoUQRC+71MU5KKwuwoBDzkZNgYENWKi99ru2tmSnu5J/4wmJx/CF1APEiGn4BPMm/gkft27CYiHYeif+v6qerFYzDz3ckSjWgmLIYbFoZ1ZSSbqkDX4I1qJ50SHJ2QD9dNNDvh/mG5xnd7GQC+Pl/Q+CQ0cmVDFkQwqKEe12otPAGFHSfvBSSIf6J30oUKTCT09j/vVk7yNIiQ4ZpPpoq1OdS1x3i6a6XsvoLAKbZJ5OVtA/OygKqvn6rP46ef0I9CfL1//VYhrB3Qx3RivhmeLprcRrNiPMGflPx0V8pPavIWirWi3zWS57g4haaOBALoI2GSvPe+YR+krWEmyKjGKz6cR6T7oi0NwnIVCoTRE9d2S3tQy3K/f7rIHBjvhHKKKZcAl7CQRWxlXwW8UMYwS0/QbgQohk2AKos57FZwLEmcQNmvqU2aHvlgZxNvplzfKadlCqc2tgfQU1h8lh9q7HNnNATLdAFjB4KSChwQRpgDgW1QsIArjssGGVpWg0o1Uz5Kq0NcwimlwtAnJhGZZel1Hddtw38SwpFflmlLhUZZ0XLlDVWxCrPClZ4rSafWUprtmfzcFR1Dm3BWZEnOYoyS5YLippJowHNAgl0U8TgX21+r0eh8PRnCjPaJnNA9sncbGevjsKXWRS5N/1uLAvDZyhIxURkmJUXghnyuPdNPtKA4d8MUbBs8gbss27KI9V29i8Mqzs0Q9RwO0UeFVa5BdgcGMBwJx/ZDgs+5DkOcYeT9gFeYF+iEdz84xD1frwNFWrTlOvxJdFrYRsI9a0yzPAQNFu/K6SMGVtnh8Pw7o8HRntUP0JzKgvXPa1LGr7Ut4s+uChwNIWEE45UHKX1qGlqwqBAAA'
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-3d. Abra uma nova sessao do Claude para usar /video-pro-3d'
