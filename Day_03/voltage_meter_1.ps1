# voltage_meter_1.ps1
$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }
$inputFile = Join-Path $scriptDir 'input.txt'

if (-not (Test-Path -LiteralPath $inputFile)) {
    throw "input.txt not found in $scriptDir"
}

# Read entire file as a single string; use Get-Content without -Raw if you want an array of lines
$batteryBanks = Get-Content -LiteralPath $inputFile

$batteryJoltages = @()

foreach ($bank in $batteryBanks) {

    $lastPos = $bank.Length -1

    for ($joltage = 9; $joltage -ge 1; $joltage--) {

        $pos = $bank.IndexOf([string]$joltage)
        if ($pos -ge 0 -and $pos -ne $lastPos) {
            $firstJoltage = [string]$joltage
            $firstJoltagePos = $pos
            break
        }
    }

    for ($joltage = 9; $joltage -ge 1; $joltage--) {

        $pos = $bank.IndexOf([string]$joltage, $firstJoltagePos + 1)
        if ($pos -ge 0) {
            $secondJoltage = [string]$joltage
            break
        }
    }

    $batteryJoltages += [decimal]($firstJoltage + $secondJoltage)
}

$sum = ($batteryJoltages | Measure-Object -Sum).Sum
return [decimal]$sum
