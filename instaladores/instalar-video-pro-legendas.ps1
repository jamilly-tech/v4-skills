$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-legendas\SKILL.md'] = 'H4sIAAAAAAAC/1VTzWrbQBC++ykGQiEB2ThOQ9L0lJgaCiWEmPQ+lsbOwmpXmZWMyakP0QdoyaG4kFMeQW/SJ+k3kp02J6GdnZnvb4fD4SBwKRe0doXEYaVx6GUloeA0KCTl6qraxXBBX3anVEQq220d8f3aPqOJbjTS58sR3SWhipUJXay0n0PJhVxjcI9sf1JSFbVuVk37u5t2pZycpxDpVspo2zLyrqw4ZTajfV6LS1bOxTceg4WWrt3irP1BS/Y8GgxBY3DwD+Ofb9/fgkP1gGYx1EIF01q04EIGw30HBU45SkK1cjDW7a/2CRtjSbUrJdVcVgm/YSnqiphGdN2EnMmFtdjQCjDWYB7ArpayisBEU1x3WgpFcoWLJdNhVQ+vbo8y4hxtEWKAF8ZTpe1Lpc4Gz11g7x4NiuT3uAP1RHF51JG44UIN2tqlhj22XJsfPzeujFQ04O5duDfpuG63NDmnHI7ktahtidqXDV2vRgLgBE5L3mvtM6okRau4RfTFyAwKeaSD2cnsdHZmvXcltIIoD410Q5ewUDKzlh8bTwen07Pp7DKj1L50fu/UUWFfdnoVru5A3MrKGRvXCYtJSVaN8oV1HY/Px5vjD5NxRguMt6gsfAQQzh20hFnvJ2OqNlbQWHDVbj9SybpCr2cwZg9lnsP+8jtbeN3bulCntIh575jGVMdRXxNQBTO1SOAGgpKs71NAMhCU1NTI6mGsAMIyBAfPiel40gGxCCVgZGMZj2Ampi8iooKLG14BUxF7H6fqYJBZbm0P8NLtMjm1PT3TpTOEjEh57nMFADh0u9CpueZqKGYY5/9J3b7osn2yXlPUIv5q/Hz3HPk1z9yZJB5JkgBAJ2YoYtkjNeqy4sGNtts1uvAS53WDQGddemRjz5k1616L7YF8/VN6m98erwqSC6FHg78ceoJjfAQAAA=='
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-legendas. Abra uma nova sessao do Claude para usar /video-pro-legendas'
