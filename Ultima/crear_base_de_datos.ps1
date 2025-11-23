# Script PowerShell para crear la base de datos UltimaDB

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Creando Base de Datos UltimaDB" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$serverInstance = "(localdb)\mssqllocaldb"
$databaseName = "UltimaDB"
$scriptPath = Join-Path $PSScriptRoot "Database_Setup.sql"

try {
    # Importar el módulo de SQL Server
    Import-Module SqlServer -ErrorAction Stop
    
    # Crear la base de datos si no existe
    Write-Host "Creando base de datos $databaseName..." -ForegroundColor Yellow
    
    $query = @"
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = '$databaseName')
BEGIN
    CREATE DATABASE $databaseName
END
"@
    
    Invoke-Sqlcmd -ServerInstance $serverInstance -Query $query -ErrorAction Stop
    Write-Host "? Base de datos verificada/creada exitosamente" -ForegroundColor Green
    Write-Host ""
    
    # Ejecutar el script de creación de tablas
    Write-Host "Creando tablas..." -ForegroundColor Yellow
    Invoke-Sqlcmd -ServerInstance $serverInstance -Database $databaseName -InputFile $scriptPath -ErrorAction Stop
    Write-Host "? Tablas creadas exitosamente" -ForegroundColor Green
    Write-Host ""
    
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "? TODO LISTO! Puedes ejecutar la app" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
}
catch {
    Write-Host "? Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Si el error es sobre el módulo SqlServer, instálalo con:" -ForegroundColor Yellow
    Write-Host "Install-Module -Name SqlServer -Scope CurrentUser" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Presiona cualquier tecla para continuar..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
