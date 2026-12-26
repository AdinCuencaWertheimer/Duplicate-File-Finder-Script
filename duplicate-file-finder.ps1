$Path = "$($env:HOMEPATH)\downloads"
$ErrorActionPreference = 'Stop'

Write-Output "### SIP EVENT BEGINS ###"

try {
    if (-not (Test-Path $Path)) {
        throw "Path '$Path' does not exist."
    }

    $files = Get-ChildItem -Path $Path -File -Recurse
    $hashTable = @{}
    $errorFiles = @()

    foreach ($file in $files) {
        try {
            $hash = (Get-FileHash -Path $file.FullName -Algorithm SHA256).Hash
            if ($hashTable.ContainsKey($hash)) {
                $hashTable[$hash] += $file.FullName
            } else {
                $hashTable[$hash] = @($file.FullName)
            }
        }
        catch {
            $errorFiles += [PSCustomObject]@{
                File  = $file.FullName
                Error = $_.Exception.Message
            }
        }
    }

    $duplicates = $hashTable.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 } | ForEach-Object {
        [PSCustomObject]@{
            Hash  = $_.Key
            Files = $_.Value
        }
    }

    $result = [PSCustomObject]@{
        Duplicates  = $duplicates
        FailedFiles = $errorFiles
    }

    $jsonOutput = $result | ConvertTo-Json -Depth 5
    Write-Output $jsonOutput
}
catch {
    Write-Output "Error: $($_.Exception.Message)"
}

Write-Output "### SIP EVENT ENDS ###"
