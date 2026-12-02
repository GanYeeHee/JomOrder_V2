$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8931/")
$listener.Start()
Write-Output "Serving jomorder on http://localhost:8931/"
$root = "C:\Users\jingz\.ilmucode\workspace\default\jomorder"
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  try {
    $path = $ctx.Request.Url.AbsolutePath
    if ($path -eq "/") { $path = "/index.html" }
    $rel = $path.Replace("/", "\")
    $file = Join-Path $root $rel
    if ((Test-Path $file -PathType Leaf) -and ((Resolve-Path $file).Path.StartsWith($root))) {
      $bytes = [System.IO.File]::ReadAllBytes($file)
      $ext = [System.IO.Path]::GetExtension($file)
      $mime = switch ($ext) {
        ".html" { "text/html; charset=utf-8" }
        ".js"   { "text/javascript" }
        ".css"  { "text/css" }
        ".svg"  { "image/svg+xml" }
        default { "application/octet-stream" }
      }
      $ctx.Response.ContentType = $mime
      $ctx.Response.ContentLength64 = $bytes.Length
      $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
      $ctx.Response.StatusCode = 404
      $msg = [System.Text.Encoding]::UTF8.GetBytes("Not found")
      $ctx.Response.OutputStream.Write($msg, 0, $msg.Length)
    }
  } catch {
    try { $ctx.Response.StatusCode = 500 } catch {}
  } finally {
    try { $ctx.Response.OutputStream.Close() } catch {}
  }
}
