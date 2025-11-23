# ?? SOLUCIÓN RÁPIDA - ERROR DE BASE DE DATOS

## ? El problema

La base de datos **UltimaDB** NO existe. Por eso aparece el error:
```
Cannot open database "UltimaDB" requested by the login
```

## ? SOLUCIONES (Elige UNA)

### **Opción 1: Crear con el script BAT (MÁS FÁCIL)**

1. Ve a la carpeta `Ultima`
2. Haz doble clic en `crear_base_de_datos.bat`
3. Espera a que termine
4. ¡Listo!

### **Opción 2: Crear con SQL Server Management Studio**

1. Abre SQL Server Management Studio (SSMS)
2. Conecta a: `(localdb)\mssqllocaldb`
3. Abre el archivo `Database_Setup.sql`
4. Presiona F5 para ejecutar
5. ¡Listo!

### **Opción 3: Desde la terminal manualmente**

Abre una terminal CMD en la carpeta Ultima y ejecuta:

```cmd
sqlcmd -S "(localdb)\mssqllocaldb" -Q "CREATE DATABASE UltimaDB"
sqlcmd -S "(localdb)\mssqllocaldb" -d UltimaDB -i Database_Setup.sql
```

### **Opción 4: Con PowerShell**

Abre PowerShell en la carpeta Ultima y ejecuta:

```powershell
.\crear_base_de_datos.ps1
```

Si sale error de permisos, ejecuta primero:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## ?? Verificar que todo está bien

Después de crear la base de datos, verifica:

```cmd
sqlcmd -S "(localdb)\mssqllocaldb" -Q "SELECT name FROM sys.databases WHERE name = 'UltimaDB'"
```

Debería mostrar: **UltimaDB**

## ?? Después de crear la BD

1. Detén la aplicación (si está corriendo)
2. Presiona F5 en Visual Studio
3. Navega a: `https://localhost:7258/tareas`
4. ¡Debería funcionar!

## ?? Lo que se corrigió

También arreglé un problema de concurrencia en el código. El `Program.cs` ahora usa `DbContextFactory` para evitar errores de múltiples operaciones simultáneas en Blazor Server.

## ?? Si sigue sin funcionar

- Verifica que LocalDB esté instalado:
  ```cmd
  sqllocaldb info
  ```
  
- Inicia LocalDB:
  ```cmd
  sqllocaldb start mssqllocaldb
  ```

- Verifica la cadena de conexión en `appsettings.json`:
  ```json
  "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=UltimaDB;Trusted_Connection=True;MultipleActiveResultSets=true"
  ```

## ?? Datos de prueba

El script `Database_Setup.sql` ya incluye datos de prueba:
- 1 usuario demo
- 4 tareas de ejemplo
- 3 contactos
- 3 notas

¡Así podrás probar la aplicación inmediatamente!
