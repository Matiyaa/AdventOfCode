# Creates <year>/<dd>/, copies the template, downloads input and puzzle text
param(
    [int]$Year = (Get-Date).Year,
    [int]$Day  = (Get-Date).Day
)

$dir = Join-Path $PSScriptRoot ("{0}\{1:D2}" -f $Year, $Day)
New-Item -ItemType Directory -Path $dir -Force | Out-Null

# Never overwrite an existing solution
$solution = Join-Path $dir "solution.py"
if (-not (Test-Path $solution)) {
    Copy-Item (Join-Path $PSScriptRoot "template.py") $solution
}

# --overwrite refreshes puzzle.md after part 1, so you get the part 2 text
aoc download --year $Year --day $Day `
    --input-file  (Join-Path $dir "input.txt") `
    --puzzle-file (Join-Path $dir "puzzle.md") `
    --overwrite