using Ultima.Components;
using Ultima.Data;
using Ultima.Repositories;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// Add services to the container.
builder.Services.AddRazorComponents()
    .AddInteractiveServerComponents();

// Configurar DbContext con SQL Server usando Factory para evitar problemas de concurrencia
builder.Services.AddDbContextFactory<AppDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection")));

// Registrar repositorios con Scoped y factory
builder.Services.AddScoped<IUsuarioRepository>(sp => 
{
    var factory = sp.GetRequiredService<IDbContextFactory<AppDbContext>>();
    return new UsuarioRepository(factory.CreateDbContext());
});

builder.Services.AddScoped<ITareaRepository>(sp => 
{
    var factory = sp.GetRequiredService<IDbContextFactory<AppDbContext>>();
    return new TareaRepository(factory.CreateDbContext());
});

builder.Services.AddScoped<IContactoRepository>(sp => 
{
    var factory = sp.GetRequiredService<IDbContextFactory<AppDbContext>>();
    return new ContactoRepository(factory.CreateDbContext());
});

builder.Services.AddScoped<INotaRepository>(sp => 
{
    var factory = sp.GetRequiredService<IDbContextFactory<AppDbContext>>();
    return new NotaRepository(factory.CreateDbContext());
});

var app = builder.Build();

// Configure the HTTP request pipeline.
if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Error", createScopeForErrors: true);
    // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
    app.UseHsts();
}

app.UseHttpsRedirection();


app.UseAntiforgery();

app.MapStaticAssets();
app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

app.Run();
