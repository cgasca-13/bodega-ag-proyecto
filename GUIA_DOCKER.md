# 🐳 Guía de Despliegue con Docker Desktop

Esta guía te ayudará a desplegar tu aplicación completa (Frontend Next.js + Backend Spring Boot + PostgreSQL) usando Docker Desktop.

## 📋 Requisitos Previos

1. **Docker Desktop instalado y corriendo**
   - Descarga desde: https://www.docker.com/products/docker-desktop
   - Asegúrate de que esté iniciado (icono de Docker en la bandeja del sistema)

2. **Git Bash o PowerShell** para ejecutar comandos

## 🚀 Pasos para Desplegar

### 1️⃣ Preparar Variables de Entorno

Crea un archivo `.env` en la raíz del proyecto (al nivel de docker-compose.yml):

```bash
# En PowerShell, desde la raíz del proyecto
Copy-Item .env.example .env
```

Luego edita el archivo `.env` con tus valores reales:

```env
# Configuración de Base de Datos
DB_NAME=bodega_db
DB_USER=bodega_user
DB_PASSWORD=tu_password_segura_aqui
DB_PORT=5435

# Puertos de servicios
BACKEND_PORT=8085
FRONTEND_PORT=3005

# URL de la API (para el frontend)
API_URL=http://localhost:8085

# JWT Secret (cambiar en producción)
JWT_SECRET=InventarioSocialServicio2025ClaveSegura!@#SuperSecreta

# Configuración de Cloudinary
CLOUDINARY_CLOUD_NAME=dbqgo71ya
CLOUDINARY_API_KEY=755467223227474
CLOUDINARY_API_SECRET=7dCegVVZSsk4DKDbCiASlYr3PZI

# Spring Profile
SPRING_PROFILE=prod
```

### 2️⃣ Construir y Levantar los Contenedores

Abre **PowerShell** en la carpeta raíz del proyecto y ejecuta:

```powershell
# Construir las imágenes y levantar todos los servicios
docker-compose up --build -d
```

**Explicación de los flags:**
- `--build`: Construye las imágenes antes de iniciar los contenedores
- `-d`: Ejecuta los contenedores en segundo plano (modo detached)

### 3️⃣ Verificar el Estado de los Servicios

```powershell
# Ver los contenedores en ejecución
docker-compose ps

# Ver los logs de todos los servicios
docker-compose logs -f

# Ver logs de un servicio específico
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f postgres
```

### 4️⃣ Acceder a la Aplicación

Una vez que todos los contenedores estén corriendo (puede tardar 2-3 minutos la primera vez):

- **Frontend**: http://localhost:3005
- **Backend API**: http://localhost:8085
- **PostgreSQL**: localhost:5435

### 5️⃣ Verificar en Docker Desktop

1. Abre **Docker Desktop**
2. Ve a la sección **Containers**
3. Deberías ver 3 contenedores corriendo:
   - `bodega-frontend`
   - `bodega-backend`
   - `bodega-postgres`

## 🛠️ Comandos Útiles

### Detener los Servicios
```powershell
docker-compose stop
```

### Iniciar los Servicios (si ya están construidos)
```powershell
docker-compose start
```

### Detener y Eliminar los Contenedores
```powershell
docker-compose down
```

### Eliminar Todo (incluyendo volúmenes/datos)
```powershell
docker-compose down -v
```

### Reconstruir un Servicio Específico
```powershell
# Reconstruir solo el backend
docker-compose up --build -d backend

# Reconstruir solo el frontend
docker-compose up --build -d frontend
```

### Ver Logs en Tiempo Real
```powershell
# Todos los servicios
docker-compose logs -f

# Solo backend
docker-compose logs -f backend

# Solo frontend
docker-compose logs -f frontend
```

### Ejecutar Comandos Dentro de un Contenedor
```powershell
# Entrar al contenedor de backend
docker exec -it bodega-backend sh

# Entrar a PostgreSQL
docker exec -it bodega-postgres psql -U bodega_user -d bodega_db
```

### Ver el Estado de los Contenedores
```powershell
docker-compose ps
```

## 🔍 Solución de Problemas

### El Backend no se Conecta a la Base de Datos

1. Verifica que PostgreSQL esté healthy:
```powershell
docker-compose ps
```

2. Revisa los logs del backend:
```powershell
docker-compose logs backend
```

3. Asegúrate de que las variables de entorno en `.env` sean correctas.

### El Frontend no Puede Comunicarse con el Backend

1. Verifica que `NEXT_PUBLIC_API_URL` apunte a `http://localhost:8085`
2. Asegúrate de que el backend esté corriendo:
```powershell
curl http://localhost:8085/api/auth/login
```

### Errores de Puerto Ya en Uso

Si ves un error como "port is already allocated":

1. Cambia los puertos en el archivo `.env`
2. O detén el servicio que esté usando ese puerto
3. Reinicia los contenedores:
```powershell
docker-compose down
docker-compose up -d
```

### Reconstruir desde Cero

Si algo no funciona correctamente:

```powershell
# Detener y eliminar todo
docker-compose down -v

# Limpiar imágenes antiguas (opcional)
docker system prune -a

# Reconstruir todo desde cero
docker-compose up --build -d
```

## 📦 Estructura de Archivos Docker

```
proyecto ag bodega/
├── docker-compose.yml          # Orquestación de todos los servicios
├── .env                        # Variables de entorno (NO subir a Git)
├── .env.example               # Ejemplo de variables de entorno
├── GUIA_DOCKER.md            # Esta guía
│
├── bodega-ag-itm/            # Frontend
│   └── Dockerfile            # Dockerfile del frontend Next.js
│
└── inventario-backend/       # Backend
    └── Dockerfile            # Dockerfile del backend Spring Boot
```

## 🎯 Checklist de Despliegue

- [ ] Docker Desktop instalado y corriendo
- [ ] Archivo `.env` creado con las variables correctas
- [ ] Ejecutar `docker-compose up --build -d`
- [ ] Esperar 2-3 minutos para que todo inicie
- [ ] Verificar en Docker Desktop que los 3 contenedores estén corriendo
- [ ] Acceder a http://localhost:3005 para ver el frontend
- [ ] Probar el login y las funcionalidades

## 📝 Notas Importantes

1. **Primera vez**: La primera construcción puede tardar 5-10 minutos dependiendo de tu conexión a internet.

2. **Datos persistentes**: Los datos de PostgreSQL se guardan en un volumen Docker, por lo que no se pierden al detener los contenedores.

3. **Producción**: Para desplegar en producción, debes:
   - Cambiar las contraseñas y secretos
   - Usar variables de entorno seguras
   - Configurar HTTPS con un reverse proxy (Nginx, Traefik)
   - Revisar las configuraciones de seguridad

4. **Actualizaciones**: Cuando hagas cambios en el código:
   ```powershell
   docker-compose up --build -d
   ```

## 🆘 Soporte

Si encuentras algún problema, revisa:
1. Los logs: `docker-compose logs -f`
2. El estado: `docker-compose ps`
3. Las variables de entorno en `.env`

¡Listo! Tu aplicación debería estar corriendo en Docker Desktop. 🎉
