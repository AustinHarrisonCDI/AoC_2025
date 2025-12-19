# invalid_id_finder_1.ps1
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

    $parts = $range.Split('-')
    if ($parts.Length -ne 2) {
        throw "Invalid ID range format: '$range'. Expected format 'start-end'."
    }

    $startId = [decimal]$parts[0]
    $endId = [decimal]$parts[1]

    for ($id = $startId; $id -le $endId; $id++) {
        $idStr = $id.ToString()

        if ($idStr.Length % 2 -eq 0) {

            $midPoint = $idStr.Length / 2
            $firstHalf = $idStr.Substring(0, $midPoint)
            $secondHalf = $idStr.Substring($midPoint)

            if ($firstHalf -eq $secondHalf) {
                $invalidIds += $id
            }
        }
    }
}

# sum all numbers in $invalidIds and return the total
$sum = ($invalidIds | Measure-Object -Sum).Sum
return [decimal]$sum
