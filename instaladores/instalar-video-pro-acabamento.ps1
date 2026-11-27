$ErrorActionPreference = 'Stop'
$base = Join-Path $env:USERPROFILE '.claude\skills'
$files = @{}
$files['video-pro-acabamento\SKILL.md'] = 'H4sIAAAAAAAC/1VTsY7UMBDt8xUj0V6WAqp0q12KkzjutAe0p9lkchhsT852otVV8A/8wEGBKLakoc2f8CU8O9o7KKJY9pvxe2+e67quPDtpaDKdaD0ErbnlPbZ80qqT2AYzJKO+oZ1MJs7flYSeINQpuflnUvzfz0f0oKugdL5e0bsIoE8SqROSw6AhcaC7ke3dKIGmBY26nTjNV9DAgalV30swAYuA4jOyciu+Y6wcByyxmB/GzmQiTidTeKyqGlKqZ7R+oiYUTpT/fP76Pz1An9Hmg7SfrImpqmlTbmvI+PnYlt69cZl5yx0vXM4oigNJy1NYtnCEi+ltYJ+Nmn/gruaEAE9uM5GIZl6dxIy9Nr4N6g03J2E4TfMxjRZAr5TEDbCFqUebUsE9jAyCCp+59Irb8S9uOPL4ou4J1XtN86/sN9NgOTGQrrSYv2S/MGS9h8Ak1tzOx0ksLJ1/R9MywTRzKNcCswiVmHQM2Vm6ONnc0L0qjqidvzkBjzjylIeUC1LAIEPG76QY1oBRKJPDUMSWgcGhuKIX26aUZDIhSlucg10IoU9sV2U8O7mFi2j3GiOSLBDx3FtxjJUGSuDUavdPypwcpBDANIP5CFmDeKAVsZNsHE2IVm/a+QHqc5DRceKuiHyTKcRxH5NJI+xFXEweji/ULIgC/ziVgg6YHxre5wN0LlHrjWdbxC3Ni7RF0KvlEZSdyg8HCqfkL43ofHuzXd9sLi+uLq/PN+tL0jE9z9GpO63LC1254eUZpA5qiuLH14JQb7MgpC8mXlV/AdD6ttnaAwAA'
foreach ($k in $files.Keys) {
  $p = Join-Path $base $k
  New-Item -ItemType Directory -Force -Path (Split-Path $p) | Out-Null
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($files[$k]))
  $gz = New-Object IO.Compression.GzipStream($ms,[IO.Compression.CompressionMode]::Decompress)
  $o = New-Object IO.MemoryStream
  $gz.CopyTo($o)
  [IO.File]::WriteAllBytes($p,$o.ToArray())
}
Write-Host 'Skill instalada: video-pro-acabamento. Abra uma nova sessao do Claude para usar /video-pro-acabamento'
