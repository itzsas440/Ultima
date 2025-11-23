# ?? Proyecto Ultima - Aplicación Personal con Blazor

[![.NET](https://img.shields.io/badge/.NET-9.0-512BD4?logo=dotnet)](https://dotnet.microsoft.com/)
[![Blazor](https://img.shields.io/badge/Blazor-Server-512BD4?logo=blazor)](https://dotnet.microsoft.com/apps/aspnet/web-apps/blazor)
[![Entity Framework](https://img.shields.io/badge/Entity%20Framework-Core%209.0-512BD4)](https://docs.microsoft.com/ef/core/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-LocalDB-CC2927?logo=microsoft-sql-server)](https://www.microsoft.com/sql-server)

## ?? Descripción

Sistema de gestión personal desarrollado con **Blazor Server** y **Entity Framework Core** que permite administrar tareas, contactos y notas de manera eficiente.

**Actividades Académicas:** 16, 19 y 20  
**Alumno:** DAMIAN REYES PEDRO  
**Fecha:** Noviembre 2025

## ? Características Principales

- ?? **Gestión de Tareas** - CRUD completo con prioridades y fechas de vencimiento
- ?? **Gestión de Contactos** - Administración de personas con información completa
- ?? **Gestión de Notas** - Sistema de notas con etiquetas y búsqueda
- ??? **Arquitectura en Capas** - Separación clara entre datos, lógica y presentación
- ?? **Patrón Repository** - Acceso a datos mediante repositorios genéricos y específicos
- ?? **Entity Framework Core** - ORM para manejo de base de datos
- ?? **Bootstrap 5** - Diseño responsive y moderno
- ? **Operaciones Asíncronas** - Mejor rendimiento con async/await

## ??? Tecnologías Utilizadas

- **.NET 9.0**
- **Blazor Server**
- **Entity Framework Core 9.0**
- **SQL Server / LocalDB**
- **Bootstrap 5**
- **Bootstrap Icons**
- **C# 13.0**

## ?? Estructura del Proyecto

```
Ultima/
??? Models/                      # Entidades del dominio
?   ??? Usuario.cs
?   ??? Tarea.cs
?   ??? Contacto.cs
?   ??? Nota.cs
??? Data/                        # Contexto de base de datos
?   ??? AppDbContext.cs
??? Repositories/                # Capa de acceso a datos
?   ??? IRepository.cs          # Interfaz genérica
?   ??? Repository.cs           # Implementación genérica
?   ??? UsuarioRepository.cs
?   ??? TareaRepository.cs
?   ??? ContactoRepository.cs
?   ??? NotaRepository.cs
??? Components/
?   ??? Pages/                   # Páginas Blazor
?   ?   ??? Tareas.razor
?   ?   ??? Personas.razor
?   ??? Layout/                  # Layout y navegación
?       ??? NavMenu.razor
?       ??? NavMenu.razor.css
??? wwwroot/                     # Archivos estáticos
??? Database_Setup.sql           # Script de creación de BD
??? Program.cs                   # Configuración de la app
??? appsettings.json            # Configuración
```

## ?? Instalación y Configuración

### Requisitos Previos

- Visual Studio 2022 o superior
- .NET 9.0 SDK
- SQL Server 2019+ / SQL Server Express / LocalDB

### Pasos de Instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/TU_USUARIO/Ultima.git
   cd Ultima
   ```

2. **Restaurar paquetes NuGet**
   ```bash
   dotnet restore
   ```

3. **Configurar la cadena de conexión**
   
   Edita `appsettings.json` y ajusta la cadena de conexión:
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=UltimaDB;Trusted_Connection=True;MultipleActiveResultSets=true"
   }
   ```

4. **Crear la base de datos**

   **Opción A - Script automático:**
   ```bash
   # Windows
   crear_base_de_datos.bat
   
   # PowerShell
   .\crear_base_de_datos.ps1
   ```

   **Opción B - Entity Framework:**
   ```bash
   dotnet ef migrations add InitialCreate
   dotnet ef database update
   ```

   **Opción C - SQL Server Management Studio:**
   - Abrir `Database_Setup.sql`
   - Ejecutar en SQL Server

5. **Ejecutar la aplicación**
   ```bash
   dotnet run
   ```
   
   O presiona **F5** en Visual Studio

6. **Navegar a la aplicación**
   ```
   https://localhost:7258
   ```

## ?? Base de Datos

### Modelo de Datos

El sistema utiliza 4 tablas principales con relaciones uno-a-muchos:

- **Usuarios** - Información de usuarios del sistema
- **Tareas** - Tareas con prioridades y fechas de vencimiento
- **Contactos** - Información de contactos personales
- **Notas** - Notas con etiquetas para clasificación

### Diagrama de Relaciones

```
Usuario (1) ??????< (N) Tarea
Usuario (1) ??????< (N) Contacto
Usuario (1) ??????< (N) Nota
```

## ?? Uso de la Aplicación

### Gestión de Tareas

1. Navega a `/tareas`
2. Haz clic en "Nueva Tarea"
3. Completa el formulario:
   - Título
   - Descripción
   - Fecha de vencimiento
   - Prioridad (Baja, Media, Alta, Urgente)
4. Guarda o cancela la operación

**Funcionalidades:**
- ? Crear nuevas tareas
- ?? Editar tareas existentes
- ?? Marcar como completadas
- ??? Eliminar tareas
- ?? Visualizar tareas vencidas
- ?? Colores por prioridad

### Gestión de Personas/Contactos

1. Navega a `/personas`
2. Haz clic en "Agregar persona"
3. Completa los datos:
   - Nombre
   - Apellido
   - Correo electrónico
   - Teléfono
   - Dirección (opcional)
4. Los contactos se muestran en tabla

**Funcionalidades:**
- ? Agregar nuevos contactos
- ?? Editar información
- ??? Eliminar contactos
- ?? Visualizar información completa
- ??? Clasificación automática

## ?? API de Repositorios

### Operaciones Genéricas (IRepository<T>)

```csharp
// Lectura
Task<T?> GetByIdAsync(int id);
Task<IEnumerable<T>> GetAllAsync();
Task<IEnumerable<T>> FindAsync(Expression<Func<T, bool>> predicate);

// Escritura
Task<T> AddAsync(T entity);
Task UpdateAsync(T entity);
Task DeleteAsync(T entity);
Task<int> SaveChangesAsync();

// Utilidades
Task<bool> ExistsAsync(int id);
Task<int> CountAsync();
```

### Repositorios Específicos

#### TareaRepository
```csharp
Task<IEnumerable<Tarea>> GetByUsuarioIdAsync(int usuarioId);
Task<IEnumerable<Tarea>> GetCompletadasAsync(int usuarioId);
Task<IEnumerable<Tarea>> GetPendientesAsync(int usuarioId);
Task<IEnumerable<Tarea>> GetByPrioridadAsync(int usuarioId, Prioridad prioridad);
Task<IEnumerable<Tarea>> GetVencidasAsync(int usuarioId);
```

#### ContactoRepository
```csharp
Task<IEnumerable<Contacto>> GetByUsuarioIdAsync(int usuarioId);
Task<IEnumerable<Contacto>> BuscarPorNombreAsync(int usuarioId, string nombre);
Task<Contacto?> GetByEmailAsync(int usuarioId, string email);
```

## ?? Capturas de Pantalla

### Gestión de Tareas
![Tareas](docs/screenshots/tareas.png)

### Gestión de Personas
![Personas](docs/screenshots/personas.png)

## ?? Testing

```bash
# Ejecutar pruebas (cuando se implementen)
dotnet test
```

## ?? Despliegue

### Publicar para Producción

```bash
dotnet publish -c Release -o ./publish
```

### Azure App Service

```bash
# Configurar Azure CLI
az login
az webapp up --name ultima-app --resource-group mi-grupo
```

## ?? Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## ?? Licencia

Este proyecto es de código abierto para fines educativos.

## ????? Autor

**DAMIAN REYES PEDRO**

- GitHub: [@TU_USUARIO](https://github.com/TU_USUARIO)
- Email: tu_email@ejemplo.com

## ?? Agradecimientos

- Profesor de la materia
- Documentación de Microsoft sobre Blazor y EF Core
- Comunidad de .NET

## ?? Recursos Adicionales

- [Documentación de Blazor](https://docs.microsoft.com/aspnet/core/blazor/)
- [Entity Framework Core](https://docs.microsoft.com/ef/core/)
- [Bootstrap 5](https://getbootstrap.com/)
- [Bootstrap Icons](https://icons.getbootstrap.com/)

---

? **Si este proyecto te fue útil, considera darle una estrella!** ?
