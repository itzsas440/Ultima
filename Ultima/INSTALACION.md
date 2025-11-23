# ?? Guía de Instalación y Configuración - Proyecto Ultima

## ?? Requisitos Previos

- Visual Studio 2022 o superior / Visual Studio Code
- .NET 9.0 SDK
- SQL Server 2019 o superior / SQL Server Express / LocalDB
- Entity Framework Core Tools

## ?? Paso 1: Restaurar Paquetes NuGet

Abre una terminal en la carpeta del proyecto y ejecuta:

```bash
dotnet restore
```

## ??? Paso 2: Configurar la Base de Datos

### Opción A: Usar Entity Framework Migrations (Recomendado)

1. **Instalar las herramientas de EF Core** (si no las tienes):
```bash
dotnet tool install --global dotnet-ef
```

2. **Crear la migración inicial**:
```bash
dotnet ef migrations add InitialCreate --project Ultima
```

3. **Aplicar la migración y crear la base de datos**:
```bash
dotnet ef database update --project Ultima
```

### Opción B: Ejecutar el Script SQL Manualmente

1. Abre SQL Server Management Studio (SSMS)
2. Conecta a tu instancia de SQL Server
3. Abre el archivo `Database_Setup.sql`
4. Ejecuta el script completo (F5)

## ?? Paso 3: Configurar la Cadena de Conexión

Edita el archivo `appsettings.json` y modifica la cadena de conexión según tu configuración:

### Para LocalDB (por defecto):
```json
"ConnectionStrings": {
  "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=UltimaDB;Trusted_Connection=True;MultipleActiveResultSets=true"
}
```

### Para SQL Server Express:
```json
"ConnectionStrings": {
  "DefaultConnection": "Server=localhost\\SQLEXPRESS;Database=UltimaDB;Trusted_Connection=True;MultipleActiveResultSets=true;TrustServerCertificate=True"
}
```

### Para SQL Server con autenticación SQL:
```json
"ConnectionStrings": {
  "DefaultConnection": "Server=TU_SERVIDOR;Database=UltimaDB;User Id=TU_USUARIO;Password=TU_CONTRASEÑA;MultipleActiveResultSets=true;TrustServerCertificate=True"
}
```

## ?? Paso 4: Compilar y Ejecutar

1. **Compilar el proyecto**:
```bash
dotnet build
```

2. **Ejecutar la aplicación**:
```bash
dotnet run --project Ultima
```

3. **Abrir en el navegador**:
   - La aplicación se abrirá automáticamente o navega a: `https://localhost:5001`

## ?? Paso 5: Verificar la Instalación

1. **Verificar que la base de datos se creó**:
   - Abre SQL Server Management Studio
   - Conecta a tu servidor
   - Verifica que existe la base de datos `UltimaDB`
   - Verifica que las tablas están creadas: `Usuarios`, `Tareas`, `Contactos`, `Notas`

2. **Probar la página de Tareas**:
   - Navega a: `https://localhost:5001/tareas`
   - Deberías ver la interfaz para gestionar tareas

## ?? Estructura de Archivos Creados

```
Ultima/
??? Models/
?   ??? Usuario.cs          # Entidad Usuario
?   ??? Tarea.cs           # Entidad Tarea
?   ??? Contacto.cs        # Entidad Contacto
?   ??? Nota.cs            # Entidad Nota
??? Data/
?   ??? AppDbContext.cs    # Contexto de Entity Framework
??? Repositories/
?   ??? IRepository.cs              # Interfaz genérica
?   ??? Repository.cs               # Implementación genérica
?   ??? UsuarioRepository.cs        # Repositorio de Usuarios
?   ??? TareaRepository.cs          # Repositorio de Tareas
?   ??? ContactoRepository.cs       # Repositorio de Contactos
?   ??? NotaRepository.cs           # Repositorio de Notas
??? Components/
?   ??? Pages/
?       ??? Tareas.razor   # Página de ejemplo para gestionar tareas
??? Database_Setup.sql     # Script SQL para crear la BD manualmente
??? Program.cs             # Configuración de la aplicación
??? appsettings.json       # Configuración (cadena de conexión)
??? README.md              # Documentación del proyecto
```

## ?? Funcionalidades Implementadas

### ? Modelos de Base de Datos
- [x] Usuario
- [x] Tarea (con prioridades y estados)
- [x] Contacto
- [x] Nota (con etiquetas)

### ? Contexto de Base de Datos
- [x] DbContext configurado
- [x] Relaciones entre entidades
- [x] Configuraciones de propiedades

### ? Repositorio CRUD
- [x] Operaciones genéricas (Create, Read, Update, Delete)
- [x] Métodos específicos por entidad
- [x] Operaciones asíncronas
- [x] Filtros y búsquedas

### ? Página de Ejemplo
- [x] Interfaz Blazor para gestionar tareas
- [x] Formulario para crear/editar tareas
- [x] Listado de tareas pendientes y completadas
- [x] Filtros por prioridad

## ?? Solución de Problemas

### Error: "No se puede conectar a la base de datos"
- Verifica que SQL Server esté ejecutándose
- Revisa la cadena de conexión en `appsettings.json`
- Asegúrate de que el usuario tenga permisos

### Error: "The entity type 'X' requires a primary key to be defined"
- Ejecuta las migraciones: `dotnet ef database update`

### Error: "Could not find tool 'dotnet-ef'"
- Instala las herramientas: `dotnet tool install --global dotnet-ef`

### La página /tareas no muestra datos
- Verifica que la base de datos tiene datos
- Ejecuta el script `Database_Setup.sql` que incluye datos de prueba
- Revisa que el `usuarioIdActual = 1` en el código coincida con un usuario existente

## ?? Próximos Pasos

1. **Crear páginas para Contactos y Notas** (similar a Tareas.razor)
2. **Implementar autenticación de usuarios**
3. **Agregar validaciones en los formularios**
4. **Implementar paginación**
5. **Agregar búsqueda y filtros avanzados**
6. **Crear tests unitarios**
7. **Agregar logging**

## ?? Documentación Adicional

- [Entity Framework Core](https://docs.microsoft.com/ef/core/)
- [Blazor](https://docs.microsoft.com/aspnet/core/blazor/)
- [.NET 9](https://docs.microsoft.com/dotnet/)

## ? Entregables Completados

- ? Estructura del modelo de la BD del escenario de aplicación personal
- ? Contexto de la base de datos (clase DbContext) del proyecto
- ? Base de datos en SQLServer (script SQL incluido)
- ? Repositorio para ejecutar las acciones CRUD
- ? Pantallas de ejecución de la aplicación (componente Tareas.razor)
- ? Clases que definen el modelo de la BD
- ? Clase que define el contexto de la BD
- ? Archivos del repositorio que define las acciones del CRUD a la BD

---

**¡El proyecto está listo para usar! ??**
