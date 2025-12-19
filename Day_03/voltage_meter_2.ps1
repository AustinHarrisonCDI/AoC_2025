# voltage_meter_2.ps1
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

    $leftPos = 0
    $overallJoltage = ""

    for ($joltageNum = 1; $joltageNum -le 12; $joltageNum++) {

        $searchLength = $bank.Length - $leftPos - 12 + $joltageNum

        for ($joltage = 9; $joltage -ge 1; $joltage--) {

            $pos = $bank.IndexOf([string]$joltage, $leftPos, $searchLength)
            if ($pos -ge 0) {
                $overallJoltage += [string]$joltage
                $leftPos = $pos +1
                break
            }
        }
    }

    $batteryJoltages += [decimal]$overallJoltage
}

$sum = ($batteryJoltages | Measure-Object -Sum).Sum
return [decimal]$sum
