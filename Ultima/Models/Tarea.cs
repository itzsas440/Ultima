namespace Ultima.Models;

public class Tarea
{
    public int Id { get; set; }
    public string Titulo { get; set; } = string.Empty;
    public string? Descripcion { get; set; }
    public DateTime FechaCreacion { get; set; }
    public DateTime? FechaVencimiento { get; set; }
    public bool Completada { get; set; }
    public Prioridad Prioridad { get; set; }
    
    // Clave foránea
    public int UsuarioId { get; set; }
    public Usuario Usuario { get; set; } = null!;
}

public enum Prioridad
{
    Baja,
    Media,
    Alta,
    Urgente
}
