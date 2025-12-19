# invalid_id_finder_2.ps1
$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }
$inputFile = Join-Path $scriptDir 'input.txt'

if (-not (Test-Path -LiteralPath $inputFile)) {
    throw "input.txt not found in $scriptDir"
}

# Read entire file as a single string; use Get-Content without -Raw if you want an array of lines
$idRanges = Get-Content -LiteralPath $inputFile

$invalidIds = @()

foreach ($range in $idRanges) {
    $range = $range.Trim()
    $startTime = Get-Date
    $startTimeString = $startTime.ToString("yyyy-MM-dd HH:mm:ss zzz")
    Write-Host ("Inspecting range: $range  Started at: $startTimeString")

    $parts = $range.Split('-')
    if ($parts.Length -ne 2) {
        throw "Invalid ID range format: '$range'. Expected format 'start-end'."
    }

    $startId = [decimal]$parts[0]
    $endId = [decimal]$parts[1]

    for ($id = $startId; $id -le $endId; $id++) {
        $idStr = $id.ToString()

        $idLen = $idStr.Length

        for ($partLen = 1; $partLen -le ($idLen/2); $partLen++) {
            # iterate $partLen from 1 up to $idLen/2
            if ($idLen % $partLen -eq 0) {
                # if $idLen is divisible by $partLen, we can split $idStr into equal sized $partLen parts
                $parts = [regex]::Matches($idStr, ".{$partLen}") | ForEach-Object { $_.Value }

                if (($parts | Select-Object -Unique).Count -eq 1) {
                    $invalidIds += $id
                    break
                }
            }
        }
    }
}

# sum all numbers in $invalidIds and return the total
$sum = ($invalidIds | Measure-Object -Sum).Sum
return [decimal]$sum
