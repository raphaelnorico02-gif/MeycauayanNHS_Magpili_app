$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $PSScriptRoot).Path
$listener = New-Object System.Net.HttpListener
$port = $null

foreach ($candidate in 8080..8090) {
    try {
        $listener.Prefixes.Clear()
        $listener.Prefixes.Add("http://localhost:$candidate/")
        $listener.Start()
        $port = $candidate
        break
    } catch {
        if ($listener.IsListening) { $listener.Stop() }
    }
}

if ($null -eq $port) {
    Write-Host 'Hindi makahanap ng available port mula 8080 hanggang 8090.' -ForegroundColor Red
    Write-Host 'Isara ang ibang local server at subukan ulit.'
    Read-Host 'Press Enter to close'
    exit 1
}

$url = "http://localhost:$port/"
Write-Host ''
Write-Host 'SHS Portal is running!' -ForegroundColor Green
Write-Host "Website: $url" -ForegroundColor Cyan
Write-Host 'Panatilihing bukas ang window na ito habang ginagamit ang website.'
Write-Host 'Pindutin ang Ctrl + C para ihinto ang server.'
Write-Host ''
Start-Process $url

$mime = @{
    '.html' = 'text/html; charset=utf-8'
    '.htm'  = 'text/html; charset=utf-8'
    '.css'  = 'text/css; charset=utf-8'
    '.js'   = 'application/javascript; charset=utf-8'
    '.json' = 'application/json; charset=utf-8'
    '.png'  = 'image/png'
    '.jpg'  = 'image/jpeg'
    '.jpeg' = 'image/jpeg'
    '.gif'  = 'image/gif'
    '.svg'  = 'image/svg+xml'
    '.ico'  = 'image/x-icon'
    '.txt'  = 'text/plain; charset=utf-8'
}

try {
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        try {
            $relative = [Uri]::UnescapeDataString($context.Request.Url.AbsolutePath.TrimStart('/'))
            if ([string]::IsNullOrWhiteSpace($relative)) { $relative = 'index.html' }
            $relative = $relative.Replace('/', [IO.Path]::DirectorySeparatorChar)
            $file = [IO.Path]::GetFullPath((Join-Path $root $relative))
            $rootPrefix = $root.TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar

            if (-not ($file.StartsWith($rootPrefix, [StringComparison]::OrdinalIgnoreCase) -or $file -eq (Join-Path $root 'index.html'))) {
                $context.Response.StatusCode = 403
                $bytes = [Text.Encoding]::UTF8.GetBytes('403 - Forbidden')
            } elseif (Test-Path -LiteralPath $file -PathType Leaf) {
                $bytes = [IO.File]::ReadAllBytes($file)
                $ext = [IO.Path]::GetExtension($file).ToLowerInvariant()
                if ($mime.ContainsKey($ext)) { $context.Response.ContentType = $mime[$ext] }
                else { $context.Response.ContentType = 'application/octet-stream' }
                $context.Response.StatusCode = 200
            } else {
                $context.Response.StatusCode = 404
                $bytes = [Text.Encoding]::UTF8.GetBytes('404 - File not found')
            }
            $context.Response.ContentLength64 = $bytes.Length
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } catch {
            try { $context.Response.StatusCode = 500 } catch {}
        } finally {
            $context.Response.OutputStream.Close()
        }
    }
} finally {
    if ($listener.IsListening) { $listener.Stop() }
    $listener.Close()
}
