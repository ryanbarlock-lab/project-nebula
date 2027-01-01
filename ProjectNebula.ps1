[CmdletBinding()]
param(
    [ValidateSet('Password', 'Pin')]
    [string]$Mode = 'Password',

    [int]$Length,

    [switch]$Copy,

    [switch]$Interactive
)

$PasswordChars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#$%^&*()-_=+'
$PinChars      = '0123456789'

if ($Interactive -or $PSBoundParameters.Count -eq 0) {
    $modeInput = Read-Host 'Mode (Password/Pin) [Password]'
    if ($modeInput -match '^(?i)pin$') { $Mode = 'Pin' } else { $Mode = 'Password' }

    $defaultLen = if ($Mode -eq 'Pin') { 6 } else { 16 }
    $lenInput   = Read-Host "Length [$defaultLen]"
    if ($lenInput -match '^\d+$') { $Length = [int]$lenInput } else { $Length = $defaultLen }

    $copyInput = Read-Host 'Copy to clipboard? (y/N) [N]'
    if ($copyInput -match '^(?i)y(es)?$') { $Copy = $true }
}

if (-not $PSBoundParameters.ContainsKey('Length') -and -not ($Interactive -or $PSBoundParameters.Count -eq 0)) {
    $Length = if ($Mode -eq 'Pin') { 6 } else { 16 }
}

if ($Mode -eq 'Pin' -and ($Length -lt 4 -or $Length -gt 12)) {
    throw 'PIN length must be between 4 and 12.'
}
if ($Mode -eq 'Password' -and ($Length -lt 8 -or $Length -gt 64)) {
    throw 'Password length must be between 8 and 64.'
}

$alphabet = if ($Mode -eq 'Pin') { $PinChars } else { $PasswordChars }
$max      = $alphabet.Length
$limit    = [int]([Math]::Floor(256 / $max) * $max)
$buf      = [byte[]]::new(1)
$chars    = [char[]]::new($Length)
$rng      = [System.Security.Cryptography.RandomNumberGenerator]::Create()

try {
    for ($i = 0; $i -lt $Length; $i++) {
        do {
            $rng.GetBytes($buf)
        } while ($buf[0] -ge $limit)

        $chars[$i] = $alphabet[$buf[0] % $max]
    }
}
finally {
    $rng.Dispose()
}

$secret = -join $chars

if ($Copy) {
    Set-Clipboard -Value $secret
    Write-Host "Generated $Mode ($Length chars) and copied to clipboard."
}
else {
    $secret
}
