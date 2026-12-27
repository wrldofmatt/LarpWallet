# Serves index.html at http://localhost:8080 (this computer only). Ctrl+C to stop.
param([int]$Port = 8080)
$file = Join-Path (Split-Path $PSScriptRoot -Parent) 'index.html'
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
Write-Host "LARP Wallet running at http://localhost:$Port/"
try {
  while ($listener.IsListening) {
    $task = $listener.GetContextAsync()
    while (-not $task.Wait(250)) { }   # short waits keep Ctrl+C responsive
    $ctx = $task.Result
    $res = $ctx.Response
    try {
      if ($ctx.Request.Url.AbsolutePath -in '/', '/index.html') {
        $bytes = [IO.File]::ReadAllBytes($file)
        $res.ContentType = 'text/html; charset=utf-8'
        $res.Headers.Add('Cache-Control', 'no-store')
        $res.ContentLength64 = $bytes.Length
        if ($ctx.Request.HttpMethod -ne 'HEAD') { $res.OutputStream.Write($bytes, 0, $bytes.Length) }
      } else { $res.StatusCode = 404 }
    } catch { Write-Host "Request failed: $($_.Exception.Message)" }
    finally { try { $res.Close() } catch { } }
  }
} finally { $listener.Close() }
