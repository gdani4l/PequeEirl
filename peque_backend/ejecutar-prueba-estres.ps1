[CmdletBinding()]
param(
    [string]$ServerHost = "localhost",
    [int]$ServerPort = 8080,
    [string]$JMeterCommand = "jmeter"
)

$ErrorActionPreference = "Stop"

function Get-PlainTextFromSecureString {
    param([Security.SecureString]$SecureValue)

    $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecureValue)
    try {
        return [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)
    }
    finally {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer)
    }
}

$scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
$testPlan = Join-Path $scriptDirectory "src\test\jmeter\estres-productos.jmx"

if (-not (Test-Path -LiteralPath $testPlan)) {
    throw "No se encontró el plan de JMeter: $testPlan"
}

$jmeterExecutable = $null
$resolvedCommand = Get-Command $JMeterCommand -ErrorAction SilentlyContinue
if ($resolvedCommand) {
    $jmeterExecutable = $resolvedCommand.Source
}
elseif ($env:JMETER_HOME) {
    $candidate = Join-Path $env:JMETER_HOME "bin\jmeter.bat"
    if (Test-Path -LiteralPath $candidate) {
        $jmeterExecutable = $candidate
    }
}

if (-not $jmeterExecutable) {
    throw "No se encontró JMeter. Instálalo y agrega su carpeta bin al PATH, o define JMETER_HOME."
}

$secureToken = Read-Host "Pega el token JWT del administrador" -AsSecureString
$jwtToken = Get-PlainTextFromSecureString -SecureValue $secureToken
if ([string]::IsNullOrWhiteSpace($jwtToken)) {
    throw "El token JWT es obligatorio."
}

$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$resultsRoot = Join-Path $scriptDirectory "resultados-estres-$timestamp"
New-Item -ItemType Directory -Path $resultsRoot | Out-Null

$stages = @(
    [pscustomobject]@{ Name = "01-usuarios-100";  Threads = 100;  Ramp = 10; Duration = 60 },
    [pscustomobject]@{ Name = "02-usuarios-1000"; Threads = 1000; Ramp = 30; Duration = 60 }
)

Write-Host ""
Write-Host "Prueba de estrés de GET /api/productos" -ForegroundColor Cyan
Write-Host "Servidor: http://${ServerHost}:${ServerPort}"
Write-Host "Resultados: $resultsRoot"
Write-Host "Duración aproximada total: 2 minutos, más el tiempo de generación de reportes"

foreach ($stage in $stages) {
    $jtlFile = Join-Path $resultsRoot ($stage.Name + ".jtl")
    $reportDirectory = Join-Path $resultsRoot ($stage.Name + "-reporte")

    Write-Host ""
    Write-Host ("Ejecutando {0}: {1} usuarios, ramp-up {2}s, duración {3}s" -f `
        $stage.Name, $stage.Threads, $stage.Ramp, $stage.Duration) -ForegroundColor Yellow

    & $jmeterExecutable `
        -n `
        -t $testPlan `
        "-Jhost=$ServerHost" `
        "-Jport=$ServerPort" `
        "-Jtoken=$jwtToken" `
        "-Jthreads=$($stage.Threads)" `
        "-Jramp=$($stage.Ramp)" `
        "-Jduration=$($stage.Duration)" `
        "-Jmax_response_ms=2000" `
        "-Jpause_ms=200" `
        -l $jtlFile `
        -e `
        -o $reportDirectory

    if ($LASTEXITCODE -ne 0) {
        throw "JMeter terminó con error en la etapa $($stage.Name). Revisa $jtlFile"
    }
}

$jwtToken = $null
$secureToken.Dispose()

Write-Host ""
Write-Host "Prueba terminada correctamente." -ForegroundColor Green
Write-Host "Abre los archivos index.html de cada carpeta *-reporte para revisar los resultados."
Write-Host "Criterios sugeridos: errores < 1 %, p95 < 2000 ms y ninguna respuesta HTTP 500."
