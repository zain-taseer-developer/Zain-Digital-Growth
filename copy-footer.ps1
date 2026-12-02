$idx = Get-Content "f:\Zain-Digital-Growth\index.html" -Raw
# extract home footer
$m = [regex]::Match($idx, '<footer class="home-footer">.*?</footer>', [System.Text.RegularExpressions.RegexOptions]::Singleline)
$homeFooter = $m.Value
if (-not $homeFooter) { Write-Output "ERROR: home footer not found"; exit 1 }

$files = Get-ChildItem -Path "f:\Zain-Digital-Growth" -Filter *.html | Where-Object { $_.Name -ne "index.html" }
foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw
    $m2 = [regex]::Match($c, '<footer>.*?</footer>', [System.Text.RegularExpressions.RegexOptions]::Singleline)
    if (-not $m2.Value) { Write-Output "SKIP (no footer): $($f.Name)"; continue }
    $c2 = $c.Replace($m2.Value, $homeFooter)
    Set-Content -Path $f.FullName -Value $c2 -NoNewline
    Write-Output "Updated: $($f.Name)"
}
