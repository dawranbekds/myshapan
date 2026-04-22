$folder = "c:\Users\USER\.gemini\antigravity\scratch\salom_dunyo"
$files = Get-ChildItem -Path $folder -Recurse -Include "*.html","*.js"
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $new = $content -replace 'Nukus · Karakalpakstan<', 'Karakalpak Souvenir Shop · Nukus<'
    $new = $new -replace "I'd like to order from Myshapan", "Hello! I'd like to order from Myshapan"
    if ($content -ne $new) {
        Set-Content -Path $file.FullName -Value $new -Encoding UTF8
        Write-Host "Updated: $($file.Name)"
    }
}
Write-Host "Done."
