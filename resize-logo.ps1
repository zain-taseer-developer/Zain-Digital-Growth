Add-Type -AssemblyName System.Drawing
$src = "f:\Zain-Digital-Growth\logo-small.png"
$dst = "f:\Zain-Digital-Growth\logo-resized.png"
$img = [System.Drawing.Image]::FromFile($src)
$size = 96
$bmp = New-Object System.Drawing.Bitmap($size, $size)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$g.DrawImage($img, 0, 0, $size, $size)
$g.Dispose()
$fs = [System.IO.File]::Create($dst)
$bmp.Save($fs, [System.Drawing.Imaging.ImageFormat]::Png)
$fs.Dispose()
$bmp.Dispose()
$img.Dispose()
Write-Output "Done"
