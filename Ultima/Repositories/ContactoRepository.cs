using Microsoft.EntityFrameworkCore;
using Ultima.Data;
using Ultima.Models;

namespace Ultima.Repositories;

public interface IContactoRepository : IRepository<Contacto>
{
    Task<IEnumerable<Contacto>> GetByUsuarioIdAsync(int usuarioId);
    Task<IEnumerable<Contacto>> BuscarPorNombreAsync(int usuarioId, string nombre);
    Task<Contacto?> GetByEmailAsync(int usuarioId, string email);
}

public class ContactoRepository : Repository<Contacto>, IContactoRepository
{
    public ContactoRepository(AppDbContext context) : base(context)
    {
    }

    public async Task<IEnumerable<Contacto>> GetByUsuarioIdAsync(int usuarioId)
    {
        return await _dbSet
            .Where(c => c.UsuarioId == usuarioId)
            .OrderBy(c => c.Nombre)
            .ThenBy(c => c.Apellido)
            .ToListAsync();
    }

    public async Task<IEnumerable<Contacto>> BuscarPorNombreAsync(int usuarioId, string nombre)
    {
        return await _dbSet
            .Where(c => c.UsuarioId == usuarioId && 
                       (c.Nombre.Contains(nombre) || 
                        (c.Apellido != null && c.Apellido.Contains(nombre))))
            .OrderBy(c => c.Nombre)
            .ToListAsync();
    }

    public async Task<Contacto?> GetByEmailAsync(int usuarioId, string email)
    {
        return await _dbSet
            .FirstOrDefaultAsync(c => c.UsuarioId == usuarioId && c.Email == email);
    }
}
