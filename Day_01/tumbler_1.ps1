# tumbler.ps1
$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }
$inputFile = Join-Path $scriptDir 'input.txt'

if (-not (Test-Path -LiteralPath $inputFile)) {
    throw "input.txt not found in $scriptDir"
}

# Read entire file as a single string; use Get-Content without -Raw if you want an array of lines
$tumblerSteps = Get-Content -LiteralPath $inputFile

$tumblerPosition = 50
$zeroHits = 0

foreach ($step in $tumblerSteps) {
    $step = $step.Trim()

    if ($step.Length -lt 2) {
        throw "Invalid step format: '$step'."
    }

    $stepDir = $step[0]
    $stepNum = [int]$step.Substring(1)

    if ($stepDir -eq 'R') {
        $tumblerPosition += $stepNum

        if (($tumblerPosition % 100) -eq 0) {
            $zeroHits += 1
        }
    }
    elseif ($stepDir -eq 'L') {
        $tumblerPosition -= $stepNum

        if (($tumblerPosition % 100) -eq 0) {
            $zeroHits += 1
        }
    }
    else {
        throw "Invalid direction letter value: '$stepDir'. Expected 'R' or 'L'."
    }

}

return $zeroHits
