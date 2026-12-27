param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Sorgente,
    [switch]$SaltaFuoriClasse
)

$repositoryRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$classiRoot = Join-Path $repositoryRoot 'classi'
$pdfRoot = Join-Path $repositoryRoot 'pdf'

if (-not (Test-Path -LiteralPath $Sorgente -PathType Leaf)) {
    throw "Sorgente non trovato: $Sorgente"
}

$sourcePath = (Resolve-Path -LiteralPath $Sorgente).Path
if ([System.IO.Path]::GetExtension($sourcePath) -ine '.tex') {
    throw "Il sorgente deve essere un file .tex: $sourcePath"
}

$classiPrefix = $classiRoot.TrimEnd('\') + '\'
if (-not $sourcePath.StartsWith($classiPrefix, [System.StringComparison]::OrdinalIgnoreCase)) {
    if ($SaltaFuoriClasse) {
        Write-Output "Archiviazione saltata: il sorgente non è in classi."
        return
    }

    throw "Il sorgente deve trovarsi dentro la cartella classi: $sourcePath"
}

$relativeSource = $sourcePath.Substring($classiPrefix.Length)
$relativePdf = [System.IO.Path]::ChangeExtension($relativeSource, '.pdf')
$sourcePdf = Join-Path $pdfRoot ([System.IO.Path]::GetFileName($relativePdf))

if (-not (Test-Path -LiteralPath $sourcePdf -PathType Leaf)) {
    throw "PDF compilato non trovato: $sourcePdf. Compila prima il sorgente."
}

$destinationPdf = Join-Path $pdfRoot $relativePdf
$destinationDirectory = Split-Path -Parent $destinationPdf
New-Item -ItemType Directory -Path $destinationDirectory -Force | Out-Null
Copy-Item -LiteralPath $sourcePdf -Destination $destinationPdf -Force

Write-Output "PDF archiviato in: $destinationPdf"

$sourceGz = [System.IO.Path]::ChangeExtension($sourcePdf, '.synctex.gz')
if (Test-Path -LiteralPath $sourceGz -PathType Leaf) {
    Remove-Item -LiteralPath $sourceGz -Force
    Write-Output "File temporaneo eliminato: $sourceGz"
}
