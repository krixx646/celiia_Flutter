while ($true) {
    $proc = Get-Process -Id 28464 -ErrorAction SilentlyContinue
    if (!$proc) { break }
    Start-Sleep -Seconds 5
}
python filter_videos.py
