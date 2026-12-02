$files = Get-ChildItem -Path "f:\Zain-Digital-Growth" -Filter *.html
foreach ($f in $files) {
    if ($f.Name -eq "index.html") { continue } # index already has it
    $c = Get-Content $f.FullName -Raw
    $old = '<h4>Project enquiries</h4><a href="mailto:zainndevv@gmail.com">zainndevv@gmail.com</a>'
    $new = '<h4>Project enquiries</h4><a href="mailto:zainndevv@gmail.com">zainndevv@gmail.com</a><p class="footer-location" style="margin-top:9px;color:#a9c4cc;font-size:.92rem">Islamabad, Pakistan</p>'
    $c2 = $c.Replace($old, $new)
    if ($c -ne $c2) {
        Set-Content -Path $f.FullName -Value $c2 -NoNewline
        Write-Output "Updated: $($f.Name)"
    }
}
