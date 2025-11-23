# Última - Aplicación Personal con Blazor y Entity Framework Core

## ?? Descripción

Este proyecto implementa una aplicación personal con las siguientes características:
- Gestión de usuarios
- Gestión de tareas con prioridades
- Gestión de contactos
- Gestión de notas con etiquetas

## ??? Estructura del Proyecto

### Modelos de la Base de Datos (`/Models`)
- **Usuario**: Entidad principal que contiene información del usuario
- **Tarea**: Gestión de tareas pendientes con prioridades y fechas
- **Contacto**: Almacenamiento de contactos personales
- **Nota**: Sistema de notas con etiquetas

### Contexto de Base de Datos (`/Data`)
- **AppDbContext**: Contexto de Entity Framework Core con todas las configuraciones

### Repositorios (`/Repositories`)
- **IRepository<T>**: Interfaz genérica con operaciones CRUD
- **Repository<T>**: Implementación genérica del repositorio
- **UsuarioRepository**: Repositorio específico para usuarios
- **TareaRepository**: Repositorio específico para tareas
- **ContactoRepository**: Repositorio específico para contactos
- **NotaRepository**: Repositorio específico para notas

## ?? Configuración Inicial

### 1. Configurar la Cadena de Conexión

La cadena de conexión está configurada en `appsettings.json`:

```json
"ConnectionStrings": {
  "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=UltimaDB;Trusted_Connection=True;MultipleActiveResultSets=true"
}
```

Modifica esta cadena según tu servidor SQL Server.

### 2. Crear la Base de Datos

Ejecuta los siguientes comandos en la Consola del Administrador de Paquetes o en la terminal:

```bash
# Crear la migración inicial
dotnet ef migrations add InitialCreate

# Aplicar la migración y crear la base de datos
dotnet ef database update
```

Si usas la Consola del Administrador de Paquetes en Visual Studio:

```powershell
Add-Migration InitialCreate
Update-Database
```

## ?? Operaciones CRUD Disponibles

### Operaciones Genéricas (Todas las entidades)
- `GetByIdAsync(int id)`: Obtener por ID
- `GetAllAsync()`: Obtener todos los registros
- `FindAsync(predicate)`: Buscar con condiciones
- `AddAsync(entity)`: Agregar nuevo registro
- `UpdateAsync(entity)`: Actualizar registro
- `DeleteAsync(entity)`: Eliminar registro
- `SaveChangesAsync()`: Guardar cambios

### Operaciones Específicas

#### Usuario
- `GetByEmailAsync(string email)`: Buscar usuario por email
- `GetWithTareasAsync(int id)`: Obtener usuario con sus tareas
- `GetWithContactosAsync(int id)`: Obtener usuario con sus contactos
- `GetWithNotasAsync(int id)`: Obtener usuario con sus notas
- `GetCompleteAsync(int id)`: Obtener usuario con todos sus datos relacionados

#### Tarea
- `GetByUsuarioIdAsync(int usuarioId)`: Obtener todas las tareas de un usuario
- `GetCompletadasAsync(int usuarioId)`: Obtener tareas completadas
- `GetPendientesAsync(int usuarioId)`: Obtener tareas pendientes
- `GetByPrioridadAsync(int usuarioId, Prioridad prioridad)`: Filtrar por prioridad
- `GetVencidasAsync(int usuarioId)`: Obtener tareas vencidas

#### Contacto
- `GetByUsuarioIdAsync(int usuarioId)`: Obtener todos los contactos de un usuario
- `BuscarPorNombreAsync(int usuarioId, string nombre)`: Buscar contactos por nombre
- `GetByEmailAsync(int usuarioId, string email)`: Buscar contacto por email

#### Nota
- `GetByUsuarioIdAsync(int usuarioId)`: Obtener todas las notas de un usuario
- `BuscarPorTituloAsync(int usuarioId, string titulo)`: Buscar por título
- `BuscarPorContenidoAsync(int usuarioId, string contenido)`: Buscar por contenido
- `GetByEtiquetaAsync(int usuarioId, string etiqueta)`: Filtrar por etiqueta
- `GetRecientesAsync(int usuarioId, int cantidad)`: Obtener las notas más recientes

## ?? Ejemplo de Uso

```csharp
// En un componente Blazor o servicio

// Inyectar el repositorio
@inject IUsuarioRepository UsuarioRepository
@inject ITareaRepository TareaRepository

// Crear un nuevo usuario
var usuario = new Usuario
{
    Nombre = "Juan Pérez",
    Email = "juan@ejemplo.com",
    FechaRegistro = DateTime.Now
};
await UsuarioRepository.AddAsync(usuario);
await UsuarioRepository.SaveChangesAsync();

// Crear una tarea para el usuario
var tarea = new Tarea
{
    Titulo = "Completar proyecto",
    Descripcion = "Finalizar el desarrollo del módulo principal",
    FechaCreacion = DateTime.Now,
    FechaVencimiento = DateTime.Now.AddDays(7),
    Prioridad = Prioridad.Alta,
    UsuarioId = usuario.Id
};
await TareaRepository.AddAsync(tarea);
await TareaRepository.SaveChangesAsync();

// Obtener tareas pendientes
var tareasPendientes = await TareaRepository.GetPendientesAsync(usuario.Id);
```

## ?? Tecnologías Utilizadas

- .NET 9.0
- Blazor Server
- Entity Framework Core 9.0
- SQL Server / LocalDB

## ?? Notas

- Los repositorios están registrados con `AddScoped` para que cada solicitud tenga su propia instancia
- El contexto de base de datos usa el patrón Unit of Work
- Todas las operaciones son asíncronas para mejor rendimiento
- Las relaciones entre entidades están configuradas con eliminación en cascada

## ?? Próximos Pasos Sugeridos

1. Implementar autenticación y autorización
2. Crear componentes Blazor para las vistas CRUD
3. Agregar validaciones de datos
4. Implementar paginación para grandes volúmenes de datos
5. Agregar logging y manejo de errores
6. Implementar pruebas unitarias
