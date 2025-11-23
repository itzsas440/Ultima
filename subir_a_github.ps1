# ========================================
# GUÍA PASO A PASO PARA SUBIR A GITHUB
# ========================================

# PASO 1: Crear un repositorio en GitHub
# ----------------------------------------
# 1. Ve a https://github.com
# 2. Haz clic en el botón "+" arriba a la derecha
# 3. Selecciona "New repository"
# 4. Nombre del repositorio: Ultima
# 5. Descripción: Sistema de gestión personal con Blazor y Entity Framework Core
# 6. Selecciona "Public" (o "Private" si prefieres)
# 7. NO marques "Initialize with README" (ya tenemos uno)
# 8. Haz clic en "Create repository"
# 9. COPIA LA URL que aparece (será algo como: https://github.com/TU_USUARIO/Ultima.git)

# PASO 2: Configurar Git localmente (solo la primera vez)
# --------------------------------------------------------
Write-Host "Configurando Git..." -ForegroundColor Yellow

# Reemplaza con tu información
$gitUserName = "TU_NOMBRE"  # Cambia esto
$gitUserEmail = "TU_EMAIL@ejemplo.com"  # Cambia esto

git config --global user.name "$gitUserName"
git config --global user.email "$gitUserEmail"

Write-Host "? Git configurado" -ForegroundColor Green

# PASO 3: Inicializar repositorio local
# --------------------------------------
Write-Host "`nInicializando repositorio local..." -ForegroundColor Yellow

# Cambiar al directorio del proyecto
Set-Location "C:\Users\juanm\source\repos\Ultima"

# Inicializar Git
git init

Write-Host "? Repositorio inicializado" -ForegroundColor Green

# PASO 4: Agregar archivos
# -------------------------
Write-Host "`nAgregando archivos al repositorio..." -ForegroundColor Yellow

# Agregar todos los archivos (excepto los del .gitignore)
git add .

Write-Host "? Archivos agregados" -ForegroundColor Green

# PASO 5: Hacer el primer commit
# -------------------------------
Write-Host "`nCreando commit inicial..." -ForegroundColor Yellow

git commit -m "Initial commit - Proyecto Ultima: Sistema de gestión personal con Blazor"

Write-Host "? Commit creado" -ForegroundColor Green

# PASO 6: Conectar con GitHub
# ----------------------------
Write-Host "`nConectando con GitHub..." -ForegroundColor Yellow
Write-Host "IMPORTANTE: Reemplaza TU_USUARIO con tu usuario de GitHub" -ForegroundColor Red

$githubUrl = "https://github.com/TU_USUARIO/Ultima.git"  # CAMBIA ESTO

git branch -M main
git remote add origin $githubUrl

Write-Host "? Conectado con GitHub" -ForegroundColor Green

# PASO 7: Subir los archivos a GitHub
# ------------------------------------
Write-Host "`nSubiendo archivos a GitHub..." -ForegroundColor Yellow
Write-Host "Esto puede tardar un momento..." -ForegroundColor Cyan

git push -u origin main

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "? ¡PROYECTO SUBIDO A GITHUB EXITOSAMENTE!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`nPuedes ver tu proyecto en:" -ForegroundColor Cyan
Write-Host $githubUrl.Replace(".git", "") -ForegroundColor Cyan

# COMANDOS ÚTILES PARA EL FUTURO
# -------------------------------
Write-Host "`n?? COMANDOS ÚTILES PARA EL FUTURO:" -ForegroundColor Yellow
Write-Host "git status           # Ver estado de archivos" -ForegroundColor White
Write-Host "git add .            # Agregar cambios" -ForegroundColor White
Write-Host "git commit -m 'msg'  # Guardar cambios" -ForegroundColor White
Write-Host "git push             # Subir a GitHub" -ForegroundColor White
Write-Host "git pull             # Descargar cambios" -ForegroundColor White
