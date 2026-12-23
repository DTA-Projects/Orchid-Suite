param([string]$SettingsFile = (Join-Path $PSScriptRoot '..\@Resources\Settings.inc'))
$ErrorActionPreference = 'Stop'

# Run in the dedicated PowerShell process only. Do not hold its working directory.
Set-Location -LiteralPath $env:SystemRoot
[Environment]::CurrentDirectory=$env:SystemRoot
$leaseFile=Join-Path $PSScriptRoot 'OrchidLease.txt'
$sessionId=''
$clock=[Diagnostics.Stopwatch]::StartNew()
$lastBeat=''
$lastSeen=0
function Test-OrchidLease {
    try {
        $row=[IO.File]::ReadAllText($leaseFile)
        if($row -match '^([0-9]{1,9}) ([0-9]{1,12})$'){
            if($sessionId -and $sessionId -ne $Matches[1]){return $false}
            $when=[long]$Matches[2]
            if(!$when){return $false}
            if($row -ne $lastBeat){
                if([math]::Abs([DateTimeOffset]::UtcNow.ToUnixTimeSeconds()-$when) -gt 8){return $false}
                $script:sessionId=$Matches[1]
                $script:lastBeat=$row
                $script:lastSeen=$clock.ElapsedMilliseconds
            }
        }
    } catch [IO.IOException] {}
    return ($sessionId -ne '' -and ($clock.ElapsedMilliseconds-$lastSeen) -lt 8000)
}
for($i=0;$i -lt 6 -and !(Test-OrchidLease);$i++){Start-Sleep -Milliseconds 100}
if(!(Test-OrchidLease)){return}
# A refresh can briefly overlap the previous worker. Only one may operate.
$lockPath=Join-Path $PSScriptRoot 'OrchidWorker.lock'
$lock=$null
for($i=0;$i -lt 24 -and !$lock;$i++){
    try {$lock=[IO.File]::Open($lockPath,'OpenOrCreate','Write','None')}
    catch [IO.IOException] {Start-Sleep -Milliseconds 125}
}
if(!$lock){return}
try {
if(!(Test-OrchidLease)){return}
$state = Join-Path $PSScriptRoot 'Levels.txt'
$part = 'INIT'
try {
    [IO.File]::WriteAllText($state,'STARTING')
    $part = 'SOURCE'
    $src = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'OrchidCore.cs'))
    $part = 'BUILD'
    [IO.File]::WriteAllText($state,'COMPILING')
    Add-Type -TypeDefinition $src -Language CSharp
    $part = 'WORKER'
    if(!(Test-OrchidLease)){return}
    $worker=[OrchidAudio.Mixer]::Start($PSScriptRoot, $SettingsFile)
    while(!$worker.Join(400)){
        if(!(Test-OrchidLease)){
            [OrchidAudio.Mixer]::Stop()
            $null=$worker.Join(600)
            break
        }
    }
} catch {
    $msg = 'ERROR ' + $part + ' ' + $_.Exception.HResult.ToString('X8')
    [IO.File]::WriteAllText($state,$msg)
    Write-Output $msg
}
} finally { $lock.Dispose() }


