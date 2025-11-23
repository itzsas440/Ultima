# ??? Comandos Útiles - Proyecto Ultima

## ?? Gestión de Paquetes

```bash
# Restaurar paquetes
dotnet restore

# Limpiar el proyecto
dotnet clean

# Ver paquetes instalados
dotnet list package
```

## ?? Compilación y Ejecución

```bash
# Compilar el proyecto
dotnet build

# Compilar en modo Release
dotnet build --configuration Release

# Ejecutar la aplicación
dotnet run

# Ejecutar con hot reload
dotnet watch run

# Ejecutar especificando el proyecto
dotnet run --project Ultima/Ultima.csproj
```

## ??? Entity Framework Core - Migraciones

```bash
# Instalar herramientas de EF Core (solo una vez)
dotnet tool install --global dotnet-ef

# Actualizar herramientas de EF Core
dotnet tool update --global dotnet-ef

# Verificar instalación
dotnet ef

# Crear migración inicial
dotnet ef migrations add InitialCreate

# Crear una nueva migración
dotnet ef migrations add NombreDeLaMigracion

# Ver lista de migraciones
dotnet ef migrations list

# Eliminar la última migración
dotnet ef migrations remove

# Aplicar migraciones (crear/actualizar BD)
dotnet ef database update

# Revertir a una migración específica
dotnet ef database update NombreDeLaMigracion

# Eliminar la base de datos
dotnet ef database drop

# Generar script SQL de las migraciones
dotnet ef migrations script

# Generar script SQL para una migración específica
dotnet ef migrations script InitialCreate
```

## ??? SQL Server / LocalDB

```bash
# Ver instancias de LocalDB
sqllocaldb info

# Crear instancia de LocalDB
sqllocaldb create MSSQLLocalDB

# Iniciar instancia de LocalDB
sqllocaldb start MSSQLLocalDB

# Detener instancia de LocalDB
sqllocaldb stop MSSQLLocalDB

# Conectar a LocalDB con SQLCMD
sqlcmd -S (localdb)\mssqllocaldb
```

## ?? Debugging y Logs

```bash
# Ejecutar con logs detallados
dotnet run --verbosity detailed

# Ver información del entorno
dotnet --info

# Ver versión de .NET
dotnet --version
```

## ?? Base de Datos - Consultas Útiles (SQL)

```sql
-- Ver todas las tablas
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_TYPE = 'BASE TABLE';

-- Ver estructura de una tabla
EXEC sp_help 'Usuarios';

-- Ver tamaño de la base de datos
EXEC sp_spaceused;

-- Ver todas las relaciones (Foreign Keys)
SELECT 
    fk.name AS ForeignKey,
    OBJECT_NAME(fk.parent_object_id) AS TableName,
    c1.name AS ColumnName,
    OBJECT_NAME(fk.referenced_object_id) AS ReferencedTable,
    c2.name AS ReferencedColumn
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc ON fk.object_id = fkc.constraint_object_id
INNER JOIN sys.columns c1 ON fkc.parent_object_id = c1.object_id AND fkc.parent_column_id = c1.column_id
INNER JOIN sys.columns c2 ON fkc.referenced_object_id = c2.object_id AND fkc.referenced_column_id = c2.column_id;

-- Backup de la base de datos
BACKUP DATABASE UltimaDB 
TO DISK = 'C:\Backup\UltimaDB.bak';

-- Restaurar base de datos
RESTORE DATABASE UltimaDB 
FROM DISK = 'C:\Backup\UltimaDB.bak';
```

## ?? Testing

```bash
# Ejecutar pruebas (cuando se creen)
dotnet test

# Ejecutar con cobertura
dotnet test --collect:"XPlat Code Coverage"
```

## ?? Publicación

```bash
# Publicar para producción
dotnet publish -c Release -o ./publish

# Publicar para Windows x64
dotnet publish -c Release -r win-x64 --self-contained

# Publicar para Linux x64
dotnet publish -c Release -r linux-x64 --self-contained
```

## ?? Análisis de Código

```bash
# Formato de código
dotnet format

# Análisis estático
dotnet build /p:EnforceCodeStyleInBuild=true
```

## ?? Comandos Rápidos para Desarrollo

```bash
# Setup inicial completo
dotnet restore && dotnet ef database update && dotnet run

# Reset de base de datos
dotnet ef database drop -f && dotnet ef database update

# Crear nueva migración y aplicar
dotnet ef migrations add NuevaMigracion && dotnet ef database update

# Ver cambios en el modelo sin aplicar
dotnet ef migrations add CheckChanges --no-build
dotnet ef migrations remove
```

## ?? Visual Studio - Package Manager Console

```powershell
# Crear migración
Add-Migration InitialCreate

# Aplicar migraciones
Update-Database

# Eliminar última migración
Remove-Migration

# Ver migraciones
Get-Migration

# Generar script SQL
Script-Migration

# Revertir a una migración específica
Update-Database NombreDeLaMigracion

# Eliminar base de datos
Drop-Database
```

## ?? Solución de Problemas Comunes

### Error: "Build failed"
```bash
dotnet clean
dotnet restore
dotnet build
```

### Error: "No se puede conectar a la BD"
```bash
# Verificar cadena de conexión en appsettings.json
# Verificar que SQL Server esté ejecutándose
sqllocaldb info
sqllocaldb start MSSQLLocalDB
```

### Error: "The migration has already been applied"
```bash
dotnet ef database drop
dotnet ef database update
```

### Limpiar todo y empezar de nuevo
```bash
dotnet clean
Remove-Item -Recurse -Force .\bin
Remove-Item -Recurse -Force .\obj
Remove-Item -Recurse -Force .\Migrations
dotnet restore
dotnet ef migrations add InitialCreate
dotnet ef database update
```

## ?? Monitoreo y Performance

```bash
# Ver uso de memoria y CPU
dotnet-counters monitor --process-id [PID]

# Profiling de la aplicación
dotnet-trace collect --process-id [PID]
```

## ?? URLs Útiles Durante el Desarrollo

- Aplicación Local: `https://localhost:5001`
- Página de Tareas: `https://localhost:5001/tareas`
- Swagger (si se configura): `https://localhost:5001/swagger`

## ?? Tips

1. Usa `dotnet watch run` para desarrollo con hot reload
2. Siempre haz backup antes de ejecutar `database drop`
3. Usa migraciones descriptivas: `Add-Migration AgregaTablaPagos`
4. Revisa los cambios antes de aplicar: `Script-Migration`
5. Mantén actualizada la documentación de cambios en el modelo

---

**Nota:** Reemplaza `[PID]` con el ID del proceso real de tu aplicación.
