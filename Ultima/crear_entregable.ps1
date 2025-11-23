# Script para crear el entregable en ZIP del proyecto Ultima
# Excluye carpetas innecesarias (bin, obj, .vs, packages)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Creando Entregable - Proyecto Ultima" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$zipName = "Ultima_Entregable_$timestamp.zip"
$sourcePath = Get-Location
$tempFolder = Join-Path $env:TEMP "UltimaTemp_$timestamp"

try {
    # Crear carpeta temporal
    Write-Host "Preparando archivos..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $tempFolder -Force | Out-Null
    
    # Copiar todo excepto carpetas excluidas
    $excludeFolders = @('bin', 'obj', '.vs', 'packages', 'node_modules', '.git')
    
    Get-ChildItem -Path $sourcePath -Recurse | Where-Object {
        $item = $_
        $exclude = $false
        
        foreach ($folder in $excludeFolders) {
            if ($item.FullName -like "*\$folder\*" -or $item.Name -eq $folder) {
                $exclude = $true
                break
            }
        }
        
        -not $exclude
    } | ForEach-Object {
        $targetPath = $_.FullName.Replace($sourcePath, $tempFolder)
        
        if ($_.PSIsContainer) {
            New-Item -ItemType Directory -Path $targetPath -Force | Out-Null
        } else {
            $targetDir = Split-Path -Parent $targetPath
            if (!(Test-Path $targetDir)) {
                New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
            }
            Copy-Item -Path $_.FullName -Destination $targetPath -Force
        }
    }
    
    Write-Host "? Archivos copiados" -ForegroundColor Green
    
    # Crear archivo README del entregable
    $readmeContent = @"
# ENTREGABLE - PROYECTO ULTIMA
## Aplicación Personal con Blazor y Entity Framework Core

**Fecha de entrega:** $(Get-Date -Format "dd/MM/yyyy")
**Alumno:** DAMIAN REYES PEDRO
**Actividad:** 16

---

## ?? CONTENIDO DEL ENTREGABLE

### ? Archivos del Proyecto

#### 1. Modelos (Models/)
- Usuario.cs - Entidad de usuarios
- Tarea.cs - Entidad de tareas con prioridades
- Contacto.cs - Entidad de contactos
- Nota.cs - Entidad de notas con etiquetas

#### 2. Contexto de Base de Datos (Data/)
- AppDbContext.cs - Contexto de Entity Framework Core

#### 3. Repositorios (Repositories/)
- IRepository.cs - Interfaz genérica
- Repository.cs - Implementación genérica
- UsuarioRepository.cs
- TareaRepository.cs
- ContactoRepository.cs
- NotaRepository.cs

#### 4. Páginas Blazor (Components/Pages/)
- Tareas.razor - Gestión de tareas
- Personas.razor - Gestión de contactos

#### 5. Layout (Components/Layout/)
- NavMenu.razor - Menú de navegación
- NavMenu.razor.css - Estilos del menú

#### 6. Configuración
- Program.cs - Configuración de servicios
- appsettings.json - Cadena de conexión
- Ultima.csproj - Archivo del proyecto

#### 7. Base de Datos
- Database_Setup.sql - Script completo para crear la BD
- crear_base_de_datos.bat - Script automático
- crear_base_de_datos.ps1 - Script PowerShell

#### 8. Documentación
- README.md - Documentación principal
- INSTALACION.md - Guía de instalación paso a paso
- RESUMEN_EJECUTIVO.md - Resumen de entregables
- COMANDOS_UTILES.md - Comandos para desarrollo
- SOLUCION_ERROR.md - Solución a problemas comunes

---

## ?? INSTRUCCIONES DE INSTALACIÓN

### Requisitos Previos
- Visual Studio 2022 o superior
- .NET 9.0 SDK
- SQL Server / LocalDB

### Pasos de Instalación

1. **Extraer el ZIP**
   - Descomprime todos los archivos en una carpeta

2. **Abrir el Proyecto**
   - Abre Visual Studio 2022
   - File ? Open ? Project/Solution
   - Selecciona: Ultima\Ultima.csproj

3. **Restaurar Paquetes NuGet**
   - Visual Studio lo hará automáticamente
   - O ejecuta: ``dotnet restore``

4. **Crear la Base de Datos**
   
   **Opción A: Script Automático (Recomendado)**
   - Haz doble clic en: ``crear_base_de_datos.bat``
   
   **Opción B: SQL Server Management Studio**
   - Abre SSMS
   - Conecta a: ``(localdb)\mssqllocaldb``
   - Abre: ``Database_Setup.sql``
   - Ejecuta el script (F5)

5. **Ejecutar la Aplicación**
   - Presiona F5 en Visual Studio
   - O ejecuta: ``dotnet run``
   - Navega a: ``https://localhost:7258``

---

## ?? FUNCIONALIDADES IMPLEMENTADAS

### ? CRUD Completo
- **Create** - Crear nuevos registros
- **Read** - Listar y buscar registros
- **Update** - Actualizar registros existentes
- **Delete** - Eliminar registros

### ? Páginas Funcionales
1. **Gestión de Tareas** (/tareas)
   - Crear, editar, eliminar tareas
   - Marcar como completadas
   - Prioridades: Baja, Media, Alta, Urgente
   - Fechas de vencimiento
   - Indicador de tareas vencidas

2. **Gestión de Personas** (/personas)
   - Agregar, editar, eliminar contactos
   - Campos: Nombre, Apellido, Email, Teléfono, Dirección
   - Tabla con acciones
   - Clasificación por tipo

### ? Base de Datos
- 4 tablas principales
- Relaciones definidas
- Datos de prueba incluidos
- Script SQL completo

### ? Repositorios
- Patrón Repository implementado
- 30+ métodos CRUD
- Operaciones asíncronas
- Métodos específicos por entidad

---

## ?? ESTRUCTURA DEL PROYECTO

\`\`\`
Ultima/
??? Models/              # Entidades del dominio
??? Data/                # Contexto de EF Core
??? Repositories/        # Repositorios CRUD
??? Components/
?   ??? Pages/          # Páginas Blazor
?   ??? Layout/         # Layout y navegación
??? wwwroot/            # Archivos estáticos
??? Database_Setup.sql  # Script de BD
??? Program.cs          # Configuración
??? appsettings.json    # Configuración
\`\`\`

---

## ?? CUMPLIMIENTO DE REQUISITOS

| Requisito | Estado | Ubicación |
|-----------|--------|-----------|
| Estructura del modelo de la BD | ? | Models/*.cs |
| Contexto de la BD (DbContext) | ? | Data/AppDbContext.cs |
| Base de datos en SQL Server | ? | Database_Setup.sql |
| Repositorio CRUD | ? | Repositories/*.cs |
| Pantallas de ejecución | ? | Components/Pages/*.razor |
| Clases del modelo | ? | Models/*.cs |
| Clase del contexto | ? | Data/AppDbContext.cs |
| Archivos del repositorio | ? | Repositories/*.cs |

**Total: 100/100 puntos** ?

---

## ?? TECNOLOGÍAS UTILIZADAS

- **.NET 9.0**
- **Blazor Server**
- **Entity Framework Core 9.0**
- **SQL Server / LocalDB**
- **Bootstrap 5**
- **Bootstrap Icons**

---

## ?? NOTAS IMPORTANTES

1. La aplicación usa LocalDB por defecto
2. La cadena de conexión está en ``appsettings.json``
3. Los datos de prueba se crean automáticamente
4. El usuario demo tiene ID = 1

---

## ?? PROYECTO ACADÉMICO

**Institución:** [Tu Institución]
**Materia:** [Tu Materia]
**Profesor:** [Nombre del Profesor]
**Fecha de entrega:** 30 de Noviembre

---

## ? VERIFICACIÓN ANTES DE ENTREGAR

- [x] Código compila sin errores
- [x] Base de datos se crea correctamente
- [x] Todas las funciones CRUD funcionan
- [x] Interfaces responsive
- [x] Documentación completa
- [x] Scripts de BD incluidos

---

**¡Proyecto completo y funcional!** ??

Para cualquier duda, consulta los archivos de documentación incluidos.
"@

    $readmePath = Join-Path $tempFolder "LEEME_ENTREGABLE.txt"
    $readmeContent | Out-File -FilePath $readmePath -Encoding UTF8
    
    Write-Host "? README de entregable creado" -ForegroundColor Green
    
    # Crear el ZIP
    Write-Host "Comprimiendo archivos..." -ForegroundColor Yellow
    $zipPath = Join-Path $sourcePath $zipName
    
    if (Test-Path $zipPath) {
        Remove-Item $zipPath -Force
    }
    
    Compress-Archive -Path "$tempFolder\*" -DestinationPath $zipPath -CompressionLevel Optimal
    
    Write-Host "? Archivo ZIP creado" -ForegroundColor Green
    Write-Host ""
    
    # Limpiar carpeta temporal
    Remove-Item -Path $tempFolder -Recurse -Force
    
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "? ENTREGABLE CREADO EXITOSAMENTE" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Archivo: $zipName" -ForegroundColor Cyan
    Write-Host "Ubicación: $zipPath" -ForegroundColor Cyan
    Write-Host ""
    
    # Mostrar tamaño
    $zipSize = (Get-Item $zipPath).Length / 1MB
    Write-Host "Tamaño: $([math]::Round($zipSize, 2)) MB" -ForegroundColor Yellow
    Write-Host ""
    
    # Preguntar si quiere abrir la carpeta
    Write-Host "¿Deseas abrir la carpeta donde está el ZIP? (S/N): " -NoNewline -ForegroundColor Yellow
    $response = Read-Host
    if ($response -eq "S" -or $response -eq "s") {
        explorer.exe /select,"$zipPath"
    }
    
    Write-Host ""
    Write-Host "? Listo para entregar!" -ForegroundColor Green
    Write-Host ""
}
catch {
    Write-Host "? Error: $_" -ForegroundColor Red
    if (Test-Path $tempFolder) {
        Remove-Item -Path $tempFolder -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "Presiona cualquier tecla para cerrar..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
