using Microsoft.EntityFrameworkCore;
using Ultima.Data;
using Ultima.Models;

namespace Ultima.Repositories;

public interface ITareaRepository : IRepository<Tarea>
{
    Task<IEnumerable<Tarea>> GetByUsuarioIdAsync(int usuarioId);
    Task<IEnumerable<Tarea>> GetCompletadasAsync(int usuarioId);
    Task<IEnumerable<Tarea>> GetPendientesAsync(int usuarioId);
    Task<IEnumerable<Tarea>> GetByPrioridadAsync(int usuarioId, Prioridad prioridad);
    Task<IEnumerable<Tarea>> GetVencidasAsync(int usuarioId);
}

public class TareaRepository : Repository<Tarea>, ITareaRepository
{
    public TareaRepository(AppDbContext context) : base(context)
    {
    }

    public async Task<IEnumerable<Tarea>> GetByUsuarioIdAsync(int usuarioId)
    {
        return await _dbSet
            .Where(t => t.UsuarioId == usuarioId)
            .OrderByDescending(t => t.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Tarea>> GetCompletadasAsync(int usuarioId)
    {
        return await _dbSet
            .Where(t => t.UsuarioId == usuarioId && t.Completada)
            .OrderByDescending(t => t.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Tarea>> GetPendientesAsync(int usuarioId)
    {
        return await _dbSet
            .Where(t => t.UsuarioId == usuarioId && !t.Completada)
            .OrderBy(t => t.FechaVencimiento)
            .ToListAsync();
    }

    public async Task<IEnumerable<Tarea>> GetByPrioridadAsync(int usuarioId, Prioridad prioridad)
    {
        return await _dbSet
            .Where(t => t.UsuarioId == usuarioId && t.Prioridad == prioridad)
            .OrderByDescending(t => t.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Tarea>> GetVencidasAsync(int usuarioId)
    {
        var fechaActual = DateTime.Now;
        return await _dbSet
            .Where(t => t.UsuarioId == usuarioId && 
                       !t.Completada && 
                       t.FechaVencimiento.HasValue && 
                       t.FechaVencimiento < fechaActual)
            .OrderBy(t => t.FechaVencimiento)
            .ToListAsync();
    }
}
