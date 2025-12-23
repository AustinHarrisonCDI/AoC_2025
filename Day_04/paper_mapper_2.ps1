# paper_mapper_2.ps1
$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }
$inputFile = Join-Path $scriptDir 'input.txt'

if (-not (Test-Path -LiteralPath $inputFile)) {
    throw "input.txt not found in $scriptDir"
}

# Read entire file as a single string; use Get-Content without -Raw if you want an array of lines
$paperArray = Get-Content -LiteralPath $inputFile

$paperArrayWidth = $paperArray[0].Length
$paperArrayHeight = $paperArray.Count
$accessiblePaperRolls = 0
$removedRolls = 1
$iteration = 0

while ($removedRolls -gt 0) {

    # Write-Host "Iteration $iteration : Removed Rolls = $removedRolls"
    # $paperArray

    $removedRolls = 0

    for ($x = 0; $x -lt $paperArrayWidth; $x++) {

        for ($y = 0; $y -lt $paperArrayHeight; $y++) {

            if ($paperArray[$y][$x] -eq '@') {

                $adjacentPaperRolls = 0

                if ((($y - 1) -ge 0) -and (($x - 1) -ge 0)) {
                    $topLeft = $paperArray[$y - 1][$x - 1]
                    if ($topLeft -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if (($y - 1) -ge 0) {
                    $top = $paperArray[$y - 1][$x]
                    if ($top -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if ((($y - 1) -ge 0) -and (($x + 1) -lt $paperArrayWidth)) {
                    $topRight = $paperArray[$y - 1][$x + 1]
                    if ($topRight -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if (($x - 1) -ge 0) {
                    $left = $paperArray[$y][$x - 1]
                    if ($left -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if (($x + 1) -lt $paperArrayWidth) {
                    $right = $paperArray[$y][$x + 1]
                    if ($right -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if ((($y + 1) -lt $paperArrayHeight) -and (($x - 1) -ge 0)) {
                    $bottomLeft = $paperArray[$y + 1][$x - 1]
                    if ($bottomLeft -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if (($y + 1) -lt $paperArrayHeight) {
                    $bottom = $paperArray[$y + 1][$x]
                    if ($bottom -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if ((($y + 1) -lt $paperArrayHeight) -and (($x + 1) -lt $paperArrayWidth)) {
                    $bottomRight = $paperArray[$y + 1][$x + 1]
                    if ($bottomRight -eq '@') {
                        $adjacentPaperRolls++
                    }
                }

                if ($adjacentPaperRolls -le 3) {
                    $accessiblePaperRolls++
                    $removedRolls++

                    # replace single character by using a mutable char array for that row
                    $chars = [char[]]$paperArray[$y]
                    $chars[$x] = 'x'
                    $paperArray[$y] = -join $chars
                }

            }
        }
    }

    $iteration++
    # Start-Sleep -Milliseconds 500
}
return [decimal]$accessiblePaperRolls
