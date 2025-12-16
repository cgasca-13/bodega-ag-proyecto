# Script de Inicio Rápido para Docker Desktop
# Ejecuta este script en PowerShell

Write-Host "🐳 Iniciando servicios de Bodega AG..." -ForegroundColor Cyan
Write-Host ""

# Verificar si Docker está corriendo
Write-Host "Verificando Docker Desktop..." -ForegroundColor Yellow
$dockerRunning = docker ps 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Docker Desktop no está corriendo. Por favor, inícialo y vuelve a ejecutar este script." -ForegroundColor Red
    exit 1
}
Write-Host "✅ Docker Desktop está corriendo" -ForegroundColor Green
Write-Host ""

# Verificar si existe el archivo .env
if (-Not (Test-Path ".env")) {
    Write-Host "⚠️  Archivo .env no encontrado. Copiando desde .env.example..." -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "✅ Archivo .env creado. Por favor, edítalo con tus valores reales antes de continuar." -ForegroundColor Green
    Write-Host ""
    Read-Host "Presiona Enter cuando hayas editado el archivo .env"
}

# Construir y levantar los servicios
Write-Host "🔨 Construyendo y levantando servicios..." -ForegroundColor Yellow
Write-Host "Esto puede tardar varios minutos la primera vez..." -ForegroundColor Gray
Write-Host ""

docker-compose up --build -d

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ ¡Servicios iniciados exitosamente!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📦 Servicios disponibles:" -ForegroundColor Cyan
    Write-Host "   - Frontend: http://localhost:3005" -ForegroundColor White
    Write-Host "   - Backend:  http://localhost:8085" -ForegroundColor White
    Write-Host "   - PostgreSQL: localhost:5435" -ForegroundColor White
    Write-Host ""
    Write-Host "📊 Ver logs:" -ForegroundColor Cyan
    Write-Host "   docker-compose logs -f" -ForegroundColor White
    Write-Host ""
    Write-Host "🛑 Detener servicios:" -ForegroundColor Cyan
    Write-Host "   docker-compose stop" -ForegroundColor White
    Write-Host ""
    Write-Host "⏱️  Espera 1-2 minutos para que todos los servicios estén completamente listos..." -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "❌ Error al iniciar los servicios. Revisa los logs con:" -ForegroundColor Red
    Write-Host "   docker-compose logs" -ForegroundColor White
}
