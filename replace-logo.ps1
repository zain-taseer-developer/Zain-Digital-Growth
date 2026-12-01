$files = Get-ChildItem -Path "f:\Zain-Digital-Growth" -Filter *.html
# header + footer: logo image only, no "Zain Digital Growth" text next to it
$old = '<img class="logo-img" src="/logo-small.png" alt="Zain Digital Growth logo" width="36" height="36">Zain Digital Growth</a>'
$new = '<img class="logo-img" src="/logo-small.png" alt="Zain Digital Growth logo" width="36" height="36"></a>'
foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw
    $c2 = $c.Replace($old, $new)
    if ($c -ne $c2) {
        Set-Content -Path $f.FullName -Value $c2 -NoNewline
        Write-Output "Updated: $($f.Name)"
    }
}
