<#
.SYNOPSIS
    Computes SHA-256 and MD5 hashes for forensic image files and recovered evidence.
#>
param(
    [Parameter(Mandatory = $false)]
    [string]$EvidenceDir = "G:\StegFilesRecovery"
)

if (-not (Test-Path $EvidenceDir)) {
    Write-Error "Directory not found: $EvidenceDir"
    exit 1
}

Get-ChildItem -Path $EvidenceDir -File | ForEach-Object {
    $sha256 = (Get-FileHash -Path $_.FullName -Algorithm SHA256).Hash
    $md5    = (Get-FileHash -Path $_.FullName -Algorithm MD5).Hash
    [PSCustomObject]@{
        File   = $_.Name
        SizeKB = [math]::Round($_.Length / 1KB, 2)
        MD5    = $md5
        SHA256 = $sha256
    }
} | Format-Table -AutoSize
