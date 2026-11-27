$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['vpia-copy-sem-cara-de-ia\SKILL.md'] = 'H4sIAAAAAAAC/21WTW/jNhC961cMlMvGsA306+JbkGSBBbbptpvtfSyNFQYUqZKUkObUH9E/EPSwSIGctr3kqn/SX9I3lOx4gQAGLJOc4Zs3b568Wq0Kx61saOgMryrf/b6K0q4qDryqZWW4qCVWwXTJeLehH8fH5GtPv45PtXj6EDy9O6MOpymvJ7lLnn7rhQY25LAqlpf6UHE3PVhpxNVMON35mMj3eZVdbVyDVI2s6Rdp/SDUcqg4Ui1z3kYC57Cgt75JgQeJcfzLL8mamHAUqcfHYBC1pF3gKDladmIQPvC94Xi6pCCxwwoTYKFiEjcYBqSOLQ8oRS/YPyMa9QvQVL6lrTjZjU+VAYpgWjHBr+lTFGK/Pxe0IjyYyGHCnTEMmbFl5iEvBBEb9XcIHkU8GvyYucn7mRx8jQ+NcdPSoJvrYoWmFSd0rtDRLE3Buq2cvNqg06L4CYmet9ZUAC6hku2eU0Xit+M/hER9i3xN72oUdUZSm/EzyAUS5RD8Bo1VLtHJFpBQ977l4lKQBus4gdNKrNsZduNnAC5OTtDSBii/2ZDrXcXUI/alf0VxpfwjsPzvjz9LxeLE3QBPzr6m6+BVVLkx3uE+cAxGQ9NbJYQugypjQ+VlbZIKx0QK40NnQAUyZpoysgBxsjU117IuEXguIb0et6aPrwcVZy7NupqKDqg6+KoPR/C1CZHwmRRwzMG3m73uAK6yBlmExkeKjN2ai+LnHsOAEg+bLevAzFQvM3eLhdxxwuTqPloxy1VhWVkslmRcZftoBu0F8qIXytOV9pOh01jlyDB+Sb31kB5UGQHX9W0eMqyUUCZHHMrj7TGitS+XRyMQtQtbn8Z/QYe2B1eT0xvmUej1yjOCfXAyQ+Yv+0JOyKghmc5P4BaLjUomTTeq/CUiD6FEdjdadPsyn41pGOh16t1Nlk2t8gSEpYrKxZ0P8A5cMT7bZBCZvUD7onDVL6Jg/FUVk8CO2vPd5rUpL4oLXEqTt7Giix5AgA2an6uO4xdsOT9VqrW/DVypuq78gIKTiuiep6FCg8+5O+9TluFbHxJMuHxvtqA/cJ7FaT/PMEoENh2m8ijthRodRb8N6g3WVxPF+ESo+avEH6XPi8fDDBcEjVlrs9JU3QcivteOIHouOtc72yvouByQbYMbUBy16hl6742/FWikvIAC+m1Qnbd+XthanWGT9y+tOmoEKDc+AbquXe87h42e6dYHh3EolcfrYCYX5fpWICX8eFPOc6rDNz4kdTZ1elPlSsrTbAutv8VEo81yV2nL1lhC80BknGVjGqeiyfYiejybDJrvHVpYfAhIGXj/MsGQJ323YBcKnx9hVuMzxia7ktxJ21kPe2d7LKsfNnsrPzh5AYSfIM5ZEZDPBjPR70WqUwyFdmF69YBlie3Bbw+/0UtjvVarfgVDAKc45bu8dn14IdfjAw2YsFkhVkLGDjsAeqdaV35t4mzyOkCugnJqj3ODUWfKNjfgy+/gmry/spbOGzUiD9NBYbghNwUsH60oNwgH5sjT6y/2Nm8ouDw/ijBbQ74mTOyd63skgKv3YvjlddOilvsMV30aD01/GHNV6lSZbeY/I74a/57fPDuYCAxJ/wVMNsXr4n/ClX0UBwkAAA=='
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: vpia-copy-sem-cara-de-ia. Abra uma nova sessao do Claude para usar /vpia-copy-sem-cara-de-ia'
