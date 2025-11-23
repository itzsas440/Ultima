namespace Ultima.Models;

public class Nota
{
    public int Id { get; set; }
    public string Titulo { get; set; } = string.Empty;
    public string Contenido { get; set; } = string.Empty;
    public DateTime FechaCreacion { get; set; }
    public DateTime? FechaModificacion { get; set; }
    public string? Etiquetas { get; set; }
    
    // Clave foránea
    public int UsuarioId { get; set; }
    public Usuario Usuario { get; set; } = null!;
}
