using Microsoft.EntityFrameworkCore;
using Ultima.Data;
using Ultima.Models;

namespace Ultima.Repositories;

public interface INotaRepository : IRepository<Nota>
{
    Task<IEnumerable<Nota>> GetByUsuarioIdAsync(int usuarioId);
    Task<IEnumerable<Nota>> BuscarPorTituloAsync(int usuarioId, string titulo);
    Task<IEnumerable<Nota>> BuscarPorContenidoAsync(int usuarioId, string contenido);
    Task<IEnumerable<Nota>> GetByEtiquetaAsync(int usuarioId, string etiqueta);
    Task<IEnumerable<Nota>> GetRecientesAsync(int usuarioId, int cantidad);
}

public class NotaRepository : Repository<Nota>, INotaRepository
{
    public NotaRepository(AppDbContext context) : base(context)
    {
    }

    public async Task<IEnumerable<Nota>> GetByUsuarioIdAsync(int usuarioId)
    {
        return await _dbSet
            .Where(n => n.UsuarioId == usuarioId)
            .OrderByDescending(n => n.FechaModificacion ?? n.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Nota>> BuscarPorTituloAsync(int usuarioId, string titulo)
    {
        return await _dbSet
            .Where(n => n.UsuarioId == usuarioId && n.Titulo.Contains(titulo))
            .OrderByDescending(n => n.FechaModificacion ?? n.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Nota>> BuscarPorContenidoAsync(int usuarioId, string contenido)
    {
        return await _dbSet
            .Where(n => n.UsuarioId == usuarioId && n.Contenido.Contains(contenido))
            .OrderByDescending(n => n.FechaModificacion ?? n.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Nota>> GetByEtiquetaAsync(int usuarioId, string etiqueta)
    {
        return await _dbSet
            .Where(n => n.UsuarioId == usuarioId && 
                       n.Etiquetas != null && 
                       n.Etiquetas.Contains(etiqueta))
            .OrderByDescending(n => n.FechaModificacion ?? n.FechaCreacion)
            .ToListAsync();
    }

    public async Task<IEnumerable<Nota>> GetRecientesAsync(int usuarioId, int cantidad)
    {
        return await _dbSet
            .Where(n => n.UsuarioId == usuarioId)
            .OrderByDescending(n => n.FechaModificacion ?? n.FechaCreacion)
            .Take(cantidad)
            .ToListAsync();
    }
}
