# Script para Detener los Servicios
# Ejecuta este script en PowerShell

Write-Host "🛑 Deteniendo servicios de Bodega AG..." -ForegroundColor Yellow
Write-Host ""

docker-compose stop

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Servicios detenidos exitosamente" -ForegroundColor Green
    Write-Host ""
    Write-Host "💡 Para iniciar nuevamente, ejecuta:" -ForegroundColor Cyan
    Write-Host "   .\start.ps1" -ForegroundColor White
    Write-Host ""
    Write-Host "🗑️  Para eliminar completamente los contenedores:" -ForegroundColor Cyan
    Write-Host "   docker-compose down" -ForegroundColor White
} else {
    Write-Host "❌ Error al detener los servicios" -ForegroundColor Red
}
