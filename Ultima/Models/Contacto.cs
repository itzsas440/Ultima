namespace Ultima.Models;

public class Contacto
{
    public int Id { get; set; }
    public string Nombre { get; set; } = string.Empty;
    public string? Apellido { get; set; }
    public string? Email { get; set; }
    public string? Telefono { get; set; }
    public string? Direccion { get; set; }
    public DateTime FechaCreacion { get; set; }
    
    // Clave foránea
    public int UsuarioId { get; set; }
    public Usuario Usuario { get; set; } = null!;
}
