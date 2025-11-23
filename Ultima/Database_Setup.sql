-- ================================================
-- Script para crear la base de datos UltimaDB
-- ================================================

-- Crear la base de datos
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'UltimaDB')
BEGIN
    CREATE DATABASE UltimaDB;
END
GO

USE UltimaDB;
GO

-- ================================================
-- Tabla: Usuarios
-- ================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Usuarios')
BEGIN
    CREATE TABLE Usuarios (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL,
        Email NVARCHAR(150) NOT NULL UNIQUE,
        FechaRegistro DATETIME2 NOT NULL DEFAULT GETDATE()
    );
END
GO

-- ================================================
-- Tabla: Tareas
-- ================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Tareas')
BEGIN
    CREATE TABLE Tareas (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Titulo NVARCHAR(200) NOT NULL,
        Descripcion NVARCHAR(1000) NULL,
        FechaCreacion DATETIME2 NOT NULL DEFAULT GETDATE(),
        FechaVencimiento DATETIME2 NULL,
        Completada BIT NOT NULL DEFAULT 0,
        Prioridad INT NOT NULL DEFAULT 0,
        UsuarioId INT NOT NULL,
        CONSTRAINT FK_Tareas_Usuarios FOREIGN KEY (UsuarioId) 
            REFERENCES Usuarios(Id) ON DELETE CASCADE
    );
    
    CREATE INDEX IX_Tareas_UsuarioId ON Tareas(UsuarioId);
    CREATE INDEX IX_Tareas_Completada ON Tareas(Completada);
    CREATE INDEX IX_Tareas_FechaVencimiento ON Tareas(FechaVencimiento);
END
GO

-- ================================================
-- Tabla: Contactos
-- ================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Contactos')
BEGIN
    CREATE TABLE Contactos (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Nombre NVARCHAR(100) NOT NULL,
        Apellido NVARCHAR(100) NULL,
        Email NVARCHAR(150) NULL,
        Telefono NVARCHAR(20) NULL,
        Direccion NVARCHAR(250) NULL,
        FechaCreacion DATETIME2 NOT NULL DEFAULT GETDATE(),
        UsuarioId INT NOT NULL,
        CONSTRAINT FK_Contactos_Usuarios FOREIGN KEY (UsuarioId) 
            REFERENCES Usuarios(Id) ON DELETE CASCADE
    );
    
    CREATE INDEX IX_Contactos_UsuarioId ON Contactos(UsuarioId);
    CREATE INDEX IX_Contactos_Nombre ON Contactos(Nombre);
END
GO

-- ================================================
-- Tabla: Notas
-- ================================================
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Notas')
BEGIN
    CREATE TABLE Notas (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Titulo NVARCHAR(200) NOT NULL,
        Contenido NVARCHAR(MAX) NOT NULL,
        FechaCreacion DATETIME2 NOT NULL DEFAULT GETDATE(),
        FechaModificacion DATETIME2 NULL,
        Etiquetas NVARCHAR(500) NULL,
        UsuarioId INT NOT NULL,
        CONSTRAINT FK_Notas_Usuarios FOREIGN KEY (UsuarioId) 
            REFERENCES Usuarios(Id) ON DELETE CASCADE
    );
    
    CREATE INDEX IX_Notas_UsuarioId ON Notas(UsuarioId);
    CREATE INDEX IX_Notas_FechaCreacion ON Notas(FechaCreacion);
END
GO

-- ================================================
-- Datos de prueba
-- ================================================

-- Insertar usuario de prueba
IF NOT EXISTS (SELECT * FROM Usuarios WHERE Email = 'demo@ultima.com')
BEGIN
    INSERT INTO Usuarios (Nombre, Email, FechaRegistro)
    VALUES ('Usuario Demo', 'demo@ultima.com', GETDATE());
    
    DECLARE @UsuarioId INT = SCOPE_IDENTITY();
    
    -- Insertar tareas de prueba
    INSERT INTO Tareas (Titulo, Descripcion, FechaCreacion, FechaVencimiento, Completada, Prioridad, UsuarioId)
    VALUES 
        ('Completar proyecto final', 'Terminar todos los módulos pendientes', GETDATE(), DATEADD(DAY, 7, GETDATE()), 0, 3, @UsuarioId),
        ('Revisar correos', 'Responder correos importantes del cliente', GETDATE(), DATEADD(DAY, 1, GETDATE()), 0, 2, @UsuarioId),
        ('Hacer ejercicio', 'Ir al gimnasio por la tarde', GETDATE(), GETDATE(), 0, 1, @UsuarioId),
        ('Comprar víveres', 'Lista de compras para la semana', GETDATE(), DATEADD(DAY, 2, GETDATE()), 1, 1, @UsuarioId);
    
    -- Insertar contactos de prueba
    INSERT INTO Contactos (Nombre, Apellido, Email, Telefono, FechaCreacion, UsuarioId)
    VALUES 
        ('Juan', 'Pérez', 'juan.perez@email.com', '+34 600 123 456', GETDATE(), @UsuarioId),
        ('María', 'García', 'maria.garcia@email.com', '+34 600 789 012', GETDATE(), @UsuarioId),
        ('Carlos', 'López', 'carlos.lopez@email.com', '+34 600 345 678', GETDATE(), @UsuarioId);
    
    -- Insertar notas de prueba
    INSERT INTO Notas (Titulo, Contenido, FechaCreacion, Etiquetas, UsuarioId)
    VALUES 
        ('Ideas para el proyecto', 'Implementar sistema de notificaciones push, mejorar la interfaz de usuario, agregar modo oscuro', GETDATE(), 'proyecto,ideas,desarrollo', @UsuarioId),
        ('Reunión del lunes', 'Puntos a tratar: presupuesto, cronograma, recursos necesarios', GETDATE(), 'reunión,trabajo', @UsuarioId),
        ('Receta de cocina', 'Ingredientes: 500g de pasta, tomate, albahaca, queso parmesano', GETDATE(), 'cocina,recetas', @UsuarioId);
END
GO

-- ================================================
-- Consultas útiles
-- ================================================

-- Ver todos los datos
SELECT * FROM Usuarios;
SELECT * FROM Tareas ORDER BY FechaCreacion DESC;
SELECT * FROM Contactos ORDER BY Nombre;
SELECT * FROM Notas ORDER BY FechaCreacion DESC;

-- Tareas pendientes por usuario
SELECT u.Nombre, t.Titulo, t.FechaVencimiento, t.Prioridad
FROM Tareas t
INNER JOIN Usuarios u ON t.UsuarioId = u.Id
WHERE t.Completada = 0
ORDER BY t.Prioridad DESC, t.FechaVencimiento;

-- Tareas vencidas
SELECT u.Nombre, t.Titulo, t.FechaVencimiento
FROM Tareas t
INNER JOIN Usuarios u ON t.UsuarioId = u.Id
WHERE t.Completada = 0 
  AND t.FechaVencimiento < GETDATE()
ORDER BY t.FechaVencimiento;

-- Contactos por usuario
SELECT u.Nombre AS Usuario, c.Nombre, c.Apellido, c.Email, c.Telefono
FROM Contactos c
INNER JOIN Usuarios u ON c.UsuarioId = u.Id
ORDER BY u.Nombre, c.Nombre;

-- Notas recientes
SELECT u.Nombre AS Usuario, n.Titulo, n.FechaCreacion, n.Etiquetas
FROM Notas n
INNER JOIN Usuarios u ON n.UsuarioId = u.Id
ORDER BY n.FechaCreacion DESC;

GO
