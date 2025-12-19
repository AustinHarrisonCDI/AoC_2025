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
$zeroTouches = 0

foreach ($step in $tumblerSteps) {
    $step = $step.Trim()

    if ($step.Length -lt 2) {
        throw "Invalid step format: '$step'."
    }

    $stepDir = $step[0]
    $stepNum = [int]$step.Substring(1)

    if ($stepDir -eq 'R') {

        $i = 0
        while ($i -lt $stepNum) {
            $tumblerPosition++

            if (($tumblerPosition % 100) -eq 0) {
                $zeroTouches += 1
            }

            $i++
        }

    }
    elseif ($stepDir -eq 'L') {

        $i = 0
        while ($i -lt $stepNum) {
            $tumblerPosition--

            if (($tumblerPosition % 100) -eq 0) {
                $zeroTouches += 1
            }

            $i++
        }

    }
    else {
        throw "Invalid direction letter value: '$stepDir'. Expected 'R' or 'L'."
    }

}

return $zeroTouches
