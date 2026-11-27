$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-direcao-criativa\SKILL.md'] = 'H4sIAAAAAAAC/21TzW7TQBC++ylGytW2CFFV1EtUlUbiUkKh3AfvJFrk3XF3batw4iF4gYpD1UNPPILfhCfh23UiWolLbM/ufPP9TKqqKjw7OaPRGtGqC1oZG6RhrZpgubcjF0Yi3rveqj+jtzidHqZfSsdzMkpueuwVz8/TE2BoG5Tendd0E4XY9xLJCN0O3N4OEkiMnRG80rU4TcDUcQCS7Ky3gZz4yHtxJXXqe03d3Iufu4QUWILiKLSzDQfaaWpm6qXluqggqlj8j+mfHz9fUiyKbbBOLD742VQjndqIOU5HHINCDcQFnR+1QELPoaQgEQwNF8uaPkAfTY/PgKgL1je2Qx3ejHlwSagPjmkXOMq6eF3Tpct6nOZJ6P+ntUMUNjJF2Ib3yOtiVdP7fN/nCwo2xsZuAJ9njY06sjHqOvO+lj2mFRXdYDDPN0YbE+FOA43yvaaP8BgptDzCSxDBbwKBtdMDl/AC48EuGU4Ntw6WVLTlVvrUZgIwz2g3eChdLF8tV8s3JfK4Q8tis9qcbE5L4iYLXJxcnF5sDuuhx2q25ZB3IoVqyjJT3rGbnlqLgG2n+zDdZxaZ+sFUn3bw/s46LEuKrpOoMbVfsTnKiRgBgll+TZ8gB3sPCjIAN8A+iemrlZxD+SJIiw1bJ4+S6yl3bEamdzV4ULF+RA/WEf5hfdjoYYnmSHVI7g1tj4N5ky7BSPZcHDYKgU2/jd2nqSnnDAY74Hj49kU5GGqG0M+59kBtkHukFNnXIfY2+TH/FwXhmPTE3mSdl7GTIAkWjGftxV82wTJz9wMAAA=='
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-direcao-criativa. Abra uma nova sessao do Claude para usar /video-pro-direcao-criativa'
