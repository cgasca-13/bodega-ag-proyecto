# 🏪 Sistema de Inventario Bodega AG

Sistema completo de gestión de inventario para almacén, desarrollado con Next.js, Spring Boot y PostgreSQL.

## 🛠️ Tecnologías

- **Frontend**: Next.js 16 + TypeScript + Tailwind CSS
- **Backend**: Spring Boot 3.5.7 + Java 21
- **Base de Datos**: PostgreSQL 16
- **Contenedores**: Docker + Docker Compose
- **Almacenamiento de Imágenes**: Cloudinary

## 📋 Características

- ✅ Gestión de productos (CRUD completo)
- ✅ Control de usuarios y roles
- ✅ Catálogos (Áreas, Marcas, Categorías, Estados)
- ✅ Historial de movimientos
- ✅ Autenticación JWT
- ✅ Subida de imágenes
- ✅ Exportación a PDF
- ✅ Sistema de alta y baja de productos

## 🚀 Inicio Rápido con Docker

### Requisitos
- [Docker Desktop](https://www.docker.com/products/docker-desktop) instalado y corriendo

### 1. Configurar Variables de Entorno

El archivo `.env` ya está creado con valores por defecto. Si necesitas cambiar algo:

```bash
notepad .env
```

### 2. Iniciar Todos los Servicios

**Opción 1: Script Automatizado (Recomendado)**
```powershell
.\start.ps1
```

**Opción 2: Manual**
```powershell
docker-compose up --build -d
```

### 3. Acceder a la Aplicación

- **Frontend**: http://localhost:3005
- **Backend API**: http://localhost:8085
- **Base de Datos**: localhost:5435

⏱️ **Espera 2-3 minutos** la primera vez para que todos los servicios inicien completamente.

### 4. Detener los Servicios

**Opción 1: Script Automatizado**
```powershell
.\stop.ps1
```

**Opción 2: Manual**
```powershell
docker-compose stop
```

## 📖 Documentación Completa

Para una guía detallada de despliegue, solución de problemas y comandos útiles, consulta:

👉 **[GUIA_DOCKER.md](GUIA_DOCKER.md)**

## 📂 Estructura del Proyecto

```
proyecto ag bodega/
├── bodega-ag-itm/           # Frontend Next.js
│   ├── app/                 # Páginas y componentes
│   ├── Dockerfile           # Imagen Docker del frontend
│   └── package.json
│
├── inventario-backend/      # Backend Spring Boot
│   ├── src/                 # Código fuente Java
│   ├── Dockerfile           # Imagen Docker del backend
│   └── pom.xml
│
├── docker-compose.yml       # Orquestación de servicios
├── .env                     # Variables de entorno
├── start.ps1               # Script de inicio rápido
├── stop.ps1                # Script de detención
└── GUIA_DOCKER.md          # Guía completa de Docker
```

## 🛠️ Comandos Útiles

### Ver Logs
```powershell
# Todos los servicios
docker-compose logs -f

# Solo un servicio
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f postgres
```

### Verificar Estado
```powershell
docker-compose ps
```

### Reiniciar un Servicio
```powershell
docker-compose restart backend
```

### Eliminar Todo
```powershell
docker-compose down -v
```

## 🔧 Desarrollo Local (Sin Docker)

### Frontend
```bash
cd bodega-ag-itm
npm install
npm run dev
# Acceder a http://localhost:3000
```

### Backend
```bash
cd inventario-backend
./mvnw spring-boot:run
# Acceder a http://localhost:8080
```

### Base de Datos
```bash
# Instalar PostgreSQL localmente
# Crear base de datos: inventario_db
# Configurar en application.properties
```

## 🔐 Configuración de Cloudinary

Para que la subida de imágenes funcione, configura tus credenciales de Cloudinary en el archivo `.env`:

```env
CLOUDINARY_CLOUD_NAME=tu_cloud_name
CLOUDINARY_API_KEY=tu_api_key
CLOUDINARY_API_SECRET=tu_api_secret
```

## 📝 Notas Importantes

1. **Primera construcción**: Puede tardar 5-10 minutos
2. **Datos persistentes**: Los datos de PostgreSQL se mantienen en volúmenes Docker
3. **Puertos**: Asegúrate de que los puertos 3005, 8085 y 5435 estén disponibles
4. **Seguridad**: Cambia las contraseñas y secretos para producción

## 🆘 Solución de Problemas

Si tienes algún problema:

1. Revisa los logs: `docker-compose logs -f`
2. Verifica el estado: `docker-compose ps`
3. Consulta la [guía completa](GUIA_DOCKER.md)
4. Reconstruye desde cero:
   ```powershell
   docker-compose down -v
   docker-compose up --build -d
   ```

## 👥 Usuarios por Defecto

El sistema crea usuarios de prueba al iniciar (si usas un script de inicialización):

- **Admin**: `admin@bodega.com` / `admin123`
- **Usuario**: `user@bodega.com` / `user123`

*(Estos usuarios deben ser configurados en tu backend o base de datos)*

## 📄 Licencia

Este proyecto es privado y está destinado para uso interno del almacén.

---

**Desarrollado para Servicio Social**  
© 2025 Sistema de Inventario Bodega AG
