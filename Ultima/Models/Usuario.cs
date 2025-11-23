namespace Ultima.Models;

public class Usuario
{
    public int Id { get; set; }
    public string Nombre { get; set; } = string.Empty;
    public string Email { get; set; } = string.Empty;
    public DateTime FechaRegistro { get; set; }
    
    // Relaciones
    public ICollection<Tarea> Tareas { get; set; } = new List<Tarea>();
    public ICollection<Contacto> Contactos { get; set; } = new List<Contacto>();
    public ICollection<Nota> Notas { get; set; } = new List<Nota>();
}
