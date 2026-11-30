# Mécanique céleste : petit serveur de fichiers local, pour Windows sans Python.
# Sert le dossier parent sur http://localhost:<Port>/ jusqu'à la fermeture de la fenêtre.
param([int]$Port = 8000)

$racine = Split-Path -Parent $PSScriptRoot
$types = @{
  '.html' = 'text/html; charset=utf-8'; '.js' = 'text/javascript; charset=utf-8'; '.css' = 'text/css; charset=utf-8'
  '.json' = 'application/json'; '.md' = 'text/markdown; charset=utf-8'; '.svg' = 'image/svg+xml'
  '.jpg' = 'image/jpeg'; '.jpeg' = 'image/jpeg'; '.png' = 'image/png'; '.gif' = 'image/gif'; '.webp' = 'image/webp'
}

$ecoute = New-Object System.Net.HttpListener
$ecoute.Prefixes.Add("http://localhost:$Port/")
try { $ecoute.Start() } catch {
  Write-Host "Impossible d'ouvrir le port $Port : il est peut-être déjà utilisé." -ForegroundColor Red
  exit 1
}
Write-Host "Serveur prêt sur http://localhost:$Port/ (Ctrl+C ou fermer la fenêtre pour arrêter)"

try {
  while ($ecoute.IsListening) {
    $ctx = $ecoute.GetContext()
    $chemin = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
    if ($chemin -eq '') { $chemin = 'index.html' }
    $fichier = [IO.Path]::GetFullPath((Join-Path $racine $chemin))
    $rep = $ctx.Response
    if ($fichier.StartsWith($racine) -and (Test-Path $fichier -PathType Leaf)) {
      $ext = [IO.Path]::GetExtension($fichier).ToLower()
      $rep.ContentType = if ($types.ContainsKey($ext)) { $types[$ext] } else { 'application/octet-stream' }
      $octets = [IO.File]::ReadAllBytes($fichier)
      $rep.ContentLength64 = $octets.Length
      $rep.OutputStream.Write($octets, 0, $octets.Length)
    } else {
      $rep.StatusCode = 404
    }
    $rep.Close()
  }
} finally {
  $ecoute.Stop()
}
