param(
    [Parameter(Mandatory=$true)][string]$UnsignedBundle,
    [Parameter(Mandatory=$true)][string]$SignedBundle,
    [Parameter(Mandatory=$true)][string]$SigningDirectory,
    [Parameter(Mandatory=$true)][string]$JavaDirectory
)
$ErrorActionPreference = 'Stop'
if (Test-Path -LiteralPath $SignedBundle) { throw 'Output already exists; choose a new filename.' }
$credentials = Get-Content -LiteralPath (Join-Path $SigningDirectory 'signing-private.json') -Raw | ConvertFrom-Json
$env:HATANYA_UPLOAD_PASSWORD = $credentials.password
try {
    $jarsigner = Join-Path $JavaDirectory 'bin\jarsigner.exe'
    $keystore = Join-Path $SigningDirectory $credentials.keystore
    & $jarsigner -keystore $keystore -storetype PKCS12 -storepass:env HATANYA_UPLOAD_PASSWORD -sigalg SHA256withRSA -digestalg SHA-256 -signedjar $SignedBundle $UnsignedBundle $credentials.alias
    if ($LASTEXITCODE -ne 0) { throw 'Bundle signing failed.' }
    & $jarsigner -verify $SignedBundle
    if ($LASTEXITCODE -ne 0) { throw 'Bundle signature verification failed.' }
    Get-FileHash -LiteralPath $SignedBundle -Algorithm SHA256
} finally {
    $env:HATANYA_UPLOAD_PASSWORD = $null
    $credentials = $null
}
