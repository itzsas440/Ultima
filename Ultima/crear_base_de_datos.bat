@echo off
echo ========================================
echo Creando Base de Datos UltimaDB
echo ========================================
echo.

sqlcmd -S "(localdb)\mssqllocaldb" -Q "CREATE DATABASE UltimaDB"

if %ERRORLEVEL% EQU 0 (
    echo Exito - Base de datos creada exitosamente
    echo.
    echo Ejecutando script de tablas...
    sqlcmd -S "(localdb)\mssqllocaldb" -d UltimaDB -i Database_Setup.sql
    if %ERRORLEVEL% EQU 0 (
        echo Exito - Tablas creadas exitosamente
        echo.
        echo ========================================
        echo TODO LISTO! Puedes ejecutar la app
        echo ========================================
    ) else (
        echo Error al crear tablas
    )
) else (
    echo Error al crear base de datos
    echo.
    echo Intentando eliminar y recrear...
    sqlcmd -S "(localdb)\mssqllocaldb" -Q "DROP DATABASE IF EXISTS UltimaDB"
    sqlcmd -S "(localdb)\mssqllocaldb" -Q "CREATE DATABASE UltimaDB"
    sqlcmd -S "(localdb)\mssqllocaldb" -d UltimaDB -i Database_Setup.sql
)

pause
