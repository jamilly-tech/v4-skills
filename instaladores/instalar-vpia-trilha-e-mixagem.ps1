$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['vpia-trilha-e-mixagem\SKILL.md'] = 'H4sIAAAAAAAC/21VTW/bRhC981cMnItNiITsJEWhQgjcpAECJG6aOAaKwIhH5Ejahtxldrmq4X8T9BC4QE695co/1jdLyR9BTpSWy9k372O2KIrMcisz2nSGi96bZs2FFK255JW0WS2h8qbrjbMzejVc9652dDZ8rcXRa+/oxTF17Jna4VswFVMttIwWe4S2JXRp464Iv7xIE/DmTxdP40JKeiZLY/V1E1u5s/Hlu+dvJ3drHv5MTEePqf6VeMHm0lHNunlCdaw+GruiT5H1WKZOQnBMS254QkDv0JCWqBrTAmfUkg3eLMX0LtzBCSjckHW0XLadrEp6F2RX1qFsbfBDy3ottwU3oZGyybaJCe3dkiGhHz4TNz3vYd0O/wA2Fjrw5eLGeEo97OHPDkSZFRAke0CnqeoddPs/JP8gy44TaS1gcknHN2eH4T+Ccjz2jX4J3XCzisN1S5VrxfbY5BZeSJSpzrsNb6TRF3IHOXpt2YQSoB7QmbvKsoJOnG+5MVcyNjA6oBI/apXnxeGjJGGe037HtU+NC+SHm3BmZVDwYEYXI9FUGK1S/s0bKnhJjYu1xQnzF3MUmp2+xqN8PHv55nh+eKg7P+hb3X4BuujUoAUfwYq7dV8jG4BDJ2Gifa9Bt3jav+Dlsq/txYGuqjNB7lYFagUtN6BubPXVyKO2e5aUnRGY8doezCg/MmOel/QUzFaiHj6a6gag+CsGMKqCKzL4q5ImwkVlRlTQc1NBflgv1sNX8P+E3sYFvI6Pxw3PTOgidIBmI9IniE0YvjA9THsKIHo2hmAGwhMiFWZnBFWPog30KOGx6uj+u6CQJC6SFSjEBaxpOUDXGFgjon96vAuJNv1Csf1IP7NN2PhvaZpe/AdA7xq5pL33h+fvp+fB1FKt2Vhd90Ax79d4rF1Tz6fl9OHMM+bN/KcZ9z1XH+dH05mXRjjI/NF0+r49/wVF8GBkY24s2Anzo5ndmXI+3aPApk4YLsDPU03AbOtSB1MM3yAEDL80IWCwIfX7XG9cxXAmnMF4jyBLAsfhQMOBQYWv83xMO8r4zinMDY9eE+pcMPpfXfDSoXVdMwy98Y06oHKhjy234NAjCylwtQuqoE4a7kRp3smmcsONYlXpBD0Gl4LrgRKIF2bRGNdLlYRaMZzemA0QawpqhELH20Rnyxaz82aVRtxKPMOxaAC6VcO/ByWdRFvdG+Lse4DmpPcOxhiMU/6IM9pYp+GpyQmi+Gpk5Y/dtOyxiTaSJg0Nn2NtHDJqWtqNjGotK775cpYd6mWgDkTVPp2Q5+kMnSEXBSOzZXZU0lu4xjt7Z/aoZbfDntKIxYpDoIavFQ7VK8F/imbjyuxhuUs1tt7Mf4QamigZlV4QY5THVn8b9+gM2P7E9ILP8NS+VmzXTqPeO2/T8JlOjiAMVu7NhQOV+MzYteg4dTqRxyGrR6dKbsfRTqNxPrVyKX6E8kZsLd5c8fAFPWbZicNS6/RenhBcpRMbfhyuV0ZpXUW/dc0mXRcBU9Wu8BiuYb1tKY9z83zckAQF1+OF428R3dyH6K9zuAh0Ym2nih8+dybd9clHKVzeQY+KU+fpVtf+kJ/KBAAfm3nqrMYpy36P6m5YQ0LEXVMnNvN86awmCkfjBkKUoK7yVd+MTs3YeO+NlVP7QF012rJFn3WCupP7U5R0ITIo0fGsTaUz0jUHwe5vZVDZsWbmewi392KZ/Q80uZnAOwkAAA=='
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: vpia-trilha-e-mixagem. Abra uma nova sessao do Claude para usar /vpia-trilha-e-mixagem'
