param([Parameter(Mandatory=$true)][string]$SamplePath)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $SamplePath).Path
$installer = Join-Path $root 'setup.exe'
if (Test-Path -LiteralPath $installer -PathType Leaf) {
    Get-AuthenticodeSignature -LiteralPath $installer | Select-Object Status, StatusMessage, SignerCertificate
    Get-FileHash -LiteralPath $installer -Algorithm SHA256
}
$manifest = Join-Path $root 'MD5\fitgirl-bins.md5'
foreach ($line in Get-Content -LiteralPath $manifest) {
    if ($line -match '^([a-fA-F0-9]{32})\s+\*?\.\.\\(fg-\d{2}\.bin)\s*$') {
        $expected = $Matches[1]; $name = $Matches[2]
        $path = Join-Path $root $name
        $actual = if (Test-Path -LiteralPath $path -PathType Leaf) { (Get-FileHash -LiteralPath $path -Algorithm MD5).Hash } else { $null }
        [pscustomobject]@{ File=$name; Expected=$expected; Actual=$actual; Result=if (-not $actual) {'Missing'} elseif ($actual -eq $expected) {'Match'} else {'Mismatch'} }
    }
}
