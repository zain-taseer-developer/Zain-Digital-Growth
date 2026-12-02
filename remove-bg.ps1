Add-Type -AssemblyName System.Drawing

$src = "f:\Zain-Digital-Growth\Zain Digital Growth Logo.png"
$fullOut = "f:\Zain-Digital-Growth\logo-full.png"
$smallOut = "f:\Zain-Digital-Growth\logo-small.png"

$bmp = [System.Drawing.Bitmap]::FromFile($src)
Write-Output "Original: $($bmp.Width)x$($bmp.Height)"

# 1. Full-size transparent version
$transparent = New-Object System.Drawing.Bitmap($bmp.Width, $bmp.Height, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($transparent)
$g.DrawImage($bmp, 0, 0, $bmp.Width, $bmp.Height)
$g.Dispose()

# Make near-white pixels transparent
for ($y = 0; $y -lt $transparent.Height; $y++) {
    for ($x = 0; $x -lt $transparent.Width; $x++) {
        $c = $transparent.GetPixel($x, $y)
        if ($c.R -gt 235 -and $c.G -gt 235 -and $c.B -gt 235) {
            $transparent.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, $c.R, $c.G, $c.B))
        }
    }
}
$transparent.Save($fullOut, [System.Drawing.Imaging.ImageFormat]::Png)

# Trim transparent margins (bounding box of non-transparent pixels)
$minX = $transparent.Width; $minY = $transparent.Height; $maxX = 0; $maxY = 0
for ($y = 0; $y -lt $transparent.Height; $y++) {
    for ($x = 0; $x -lt $transparent.Width; $x++) {
        if ($transparent.GetPixel($x, $y).A -gt 10) {
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
            if ($y -lt $minY) { $minY = $y }
            if ($y -gt $maxY) { $maxY = $y }
        }
    }
}
$w = $maxX - $minX + 1; $h = $maxY - $minY + 1
$trimmed = $transparent.Clone((New-Object System.Drawing.Rectangle($minX, $minY, $w, $h)), [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$trimmed.Save($fullOut, [System.Drawing.Imaging.ImageFormat]::Png)
Write-Output "Full trimmed: $($trimmed.Width)x$($trimmed.Height)"

# 2. Small header/footer version (height 72px, 2x for retina)
$targetH = 72
$targetW = [int]($trimmed.Width * $targetH / $trimmed.Height)
$small = New-Object System.Drawing.Bitmap($targetW, $targetH, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g2 = [System.Drawing.Graphics]::FromImage($small)
$g2.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g2.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
$g2.DrawImage($trimmed, 0, 0, $targetW, $targetH)
$g2.Dispose()
$small.Save($smallOut, [System.Drawing.Imaging.ImageFormat]::Png)
Write-Output "Small: $($small.Width)x$($small.Height)"

$bmp.Dispose(); $transparent.Dispose(); $trimmed.Dispose(); $small.Dispose()
$f1 = Get-Item $fullOut; $f2 = Get-Item $smallOut
Write-Output "Full: $($f1.Length) bytes | Small: $($f2.Length) bytes"
