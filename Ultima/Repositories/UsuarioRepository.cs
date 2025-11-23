using Microsoft.EntityFrameworkCore;
using Ultima.Data;
using Ultima.Models;

namespace Ultima.Repositories;

public interface IUsuarioRepository : IRepository<Usuario>
{
    Task<Usuario?> GetByEmailAsync(string email);
    Task<Usuario?> GetWithTareasAsync(int id);
    Task<Usuario?> GetWithContactosAsync(int id);
    Task<Usuario?> GetWithNotasAsync(int id);
    Task<Usuario?> GetCompleteAsync(int id);
}

public class UsuarioRepository : Repository<Usuario>, IUsuarioRepository
{
    public UsuarioRepository(AppDbContext context) : base(context)
    {
    }

    public async Task<Usuario?> GetByEmailAsync(string email)
    {
        return await _dbSet.FirstOrDefaultAsync(u => u.Email == email);
    }

    public async Task<Usuario?> GetWithTareasAsync(int id)
    {
        return await _dbSet
            .Include(u => u.Tareas)
            .FirstOrDefaultAsync(u => u.Id == id);
    }

    public async Task<Usuario?> GetWithContactosAsync(int id)
    {
        return await _dbSet
            .Include(u => u.Contactos)
            .FirstOrDefaultAsync(u => u.Id == id);
    }

    public async Task<Usuario?> GetWithNotasAsync(int id)
    {
        return await _dbSet
            .Include(u => u.Notas)
            .FirstOrDefaultAsync(u => u.Id == id);
    }

    public async Task<Usuario?> GetCompleteAsync(int id)
    {
        return await _dbSet
            .Include(u => u.Tareas)
            .Include(u => u.Contactos)
            .Include(u => u.Notas)
            .FirstOrDefaultAsync(u => u.Id == id);
    }
}
