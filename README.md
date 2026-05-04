# 🏗️ Brisas Scaffolding

<div align="center">

![Brisas Scaffolding](https://img.shields.io/badge/Brisas-Scaffolding%20Template-purple?style=for-the-badge&logo=laravel)

**Complete Multi-Tenant Enterprise Architecture Scaffolding**

[![Admin Central](https://img.shields.io/badge/Admin%20Central-Frontend%20Platform-blue?style=flat&logo=tailwindcss)](./admincentral/)
[![ApiBrisas](https://img.shields.io/badge/ApiBrisas-Backend%20API-green?style=flat&logo=laravel)](./apibrisas/)
[![Docker](https://img.shields.io/badge/Docker-Orchestrated-2496ED?style=flat&logo=docker)](./docker-compose.yml)
[![Multi-Tenant](https://img.shields.io/badge/Multi--Tenant-Architecture-orange?style=flat)](https://tenancyforlaravel.com)

[🚀 **Quick Start**](#🚀-inicio-rápido) • [🏗️ **Architecture**](#🏗️-arquitectura-completa) • [🐳 **Full Setup**](#🐳-setup-completo) • [📚 **Documentation**](#📚-documentación)

</div>

---

## 🎯 **¿Qué es Brisas Scaffolding?**

**Brisas Scaffolding** es una plantilla completa y lista para usar que incluye **dos aplicaciones Laravel** completamente funcionales y integradas:

- **🎨 Admin Central**: Frontend de gestión multi-tenant con UI avanzada
- **🏢 ApiBrisas**: Backend API multi-tenant con PostgreSQL y Redis

Perfect para **kickstart** proyectos empresariales que requieren arquitectura multi-tenant robusta y moderna.

---

## 🌟 **¿Por Qué Usar Este Scaffolding?**

### ⚡ **Desarrollo Ultrarrápido**
- ✅ **2 aplicaciones** listas en minutos
- ✅ **Base de datos** configurada automáticamente
- ✅ **Docker** orchestration incluida
- ✅ **Multi-tenancy** funcionando out-of-the-box

### 🏢 **Arquitectura Enterprise**
- ✅ **Separation of Concerns**: Frontend/Backend independientes
- ✅ **Scalabilidad**: Cada componente escala independientemente
- ✅ **Seguridad**: RBAC y JWT authentication
- ✅ **Performance**: Cache Redis y optimizaciones

### 🛠️ **Stack Moderno Completo**
- ✅ **Laravel 11** con las últimas features
- ✅ **PostgreSQL 15** + **Redis 7**
- ✅ **Tailwind CSS** con animaciones avanzadas
- ✅ **VitalAccess RBAC** system
- ✅ **Stancl/Tenancy** multi-tenant architecture

---

## 🏗️ **Arquitectura Completa**

```
🏗️ Brisas Scaffolding
├── 🎨 AdminCentral (Frontend)
│   ├── 🌐 Laravel 11 + Tailwind CSS
│   ├── 🌍 Bilingual System (EN/ES)
│   ├── 🎭 Advanced Animations & Effects
│   ├── 🔐 Authentication & RBAC
│   └── 📊 Tenant Management UI
│
├── 🏢 ApiBrisas (Backend API)
│   ├── 🚀 Laravel 11 API Framework
│   ├── 🐘 PostgreSQL 15 Database
│   ├── 🔴 Redis 7 Cache & Sessions
│   ├── 🏠 Multi-Tenant Architecture
│   └── 🔗 RESTful API Endpoints
│
└── 🐳 Docker Orchestration
    ├── AdminCentral (Port 8000)
    ├── ApiBrisas (Port 8001)
    ├── PostgreSQL (Port 5432)
    ├── Redis (Port 6379)
    └── Nginx Load Balancer
```

### 🔄 **Data Flow Architecture**

```
👤 User Browser
    ↓
🎨 Admin Central (Frontend)
    ↓ HTTP/HTTPS
🔗 API Gateway / Load Balancer
    ↓
🏢 ApiBrisas (Backend API)
    ↓
🐘 PostgreSQL (Multi-Tenant DBs)
    ↓
🔴 Redis (Cache & Sessions)
```

---

## 🚀 **Inicio Rápido**

### 📋 **Prerrequisitos**
- **Docker** & **Docker Compose** 20+
- **Git** 2.30+
- **16GB RAM** recomendado (mínimo 8GB)
- Puertos **8000, 8001, 5432, 6379** disponibles

### ⚡ **Setup en 3 Comandos**

```bash
# 1️⃣ Clonar scaffolding
git clone https://github.com/Brisask/brisas-scaffolding.git
cd brisas-scaffolding

# 2️⃣ Ejecutar setup automático
chmod +x setup-all.sh
./setup-all.sh

# 3️⃣ Verificar aplicaciones
curl http://localhost:8000  # Admin Central
curl http://localhost:8001  # ApiBrisas API
```

🎉 **¡Listo!** Tienes ambas aplicaciones funcionando

---

## 🐳 **Setup Completo**

### 🔥 **Opción 1: Automática (Recomendada)**

```bash
# Setup completo automático
./setup-all.sh

# Lo que hace internamente:
# - Configura variables de entorno
# - Instala dependencias de ambas apps
# - Levanta servicios Docker
# - Ejecuta migraciones
# - Crea datos de prueba
# - Configura networking entre apps
```

### 🔧 **Opción 2: Manual (Paso a Paso)**

```bash
# 1️⃣ Setup AdminCentral
cd admincentral
cp .env.example .env
composer install
npm install && npm run build
php artisan key:generate

# 2️⃣ Setup ApiBrisas  
cd ../apibrisas
cp .env.example .env
composer install
php artisan key:generate

# 3️⃣ Levantar servicios
docker-compose up -d

# 4️⃣ Configurar base de datos
cd apibrisas
php artisan migrate
php artisan tenants:migrate

# 5️⃣ Crear datos de prueba
php artisan db:seed
cd ../admincentral
php artisan db:seed
```

### 📊 **Servicios Incluidos**

| Servicio | Puerto | URL | Propósito |
|----------|--------|-----|-----------|
| **Admin Central** | 8000 | http://localhost:8000 | Frontend de gestión |
| **ApiBrisas API** | 8001 | http://localhost:8001 | Backend API |
| **PostgreSQL** | 5432 | localhost:5432 | Base de datos principal |
| **Redis** | 6379 | localhost:6379 | Cache y sessions |
| **Nginx** | 80 | http://localhost | Load balancer |

---

## 🎮 **Demo y Testing**

### 🔑 **Credenciales Demo**
```bash
# Admin Central
Email:    admin@admincentral.com
Password: AdminCentral2024!

# ApiBrisas (cada tenant tiene su propio admin)
Tenant:   demo.localhost
Email:    admin@demo.localhost
Password: DemoPassword123!
```

### 🧪 **Testing Rápido**

```bash
# Test Admin Central
curl http://localhost:8000
# Expected: Página de bienvenida bilingüe

# Test ApiBrisas
curl http://localhost:8001/api/status
# Expected: {"status": "OK", "service": "ApiBrisas"}

# Test Multi-Tenancy
curl -H "Host: demo.localhost" http://localhost:8001/api/tenant-info
# Expected: {"tenant_id": "...", "domain": "demo.localhost"}

# Test Database
docker exec -it brisas-postgres psql -U postgres -l
# Expected: Lista de bases de datos incluyendo tenant_*
```

---

## 📚 **Documentación**

### 📖 **Documentación por Componente**

- **[📘 Admin Central README](./admincentral/README.md)**
  - UI Components y Tailwind CSS
  - Sistema bilingüe
  - Gestión de tenants
  - Docker deployment

- **[📗 ApiBrisas README](./apibrisas/README.md)**  
  - Multi-tenant architecture
  - API endpoints
  - Database design
  - Redis configuration

### 🔧 **Guías de Configuración**

<details>
<summary><strong>⚙️ Variables de Entorno</strong></summary>

```bash
# AdminCentral (.env)
APP_NAME="Admin Central"
APP_URL=http://localhost:8000
APIBRISAS_URL=http://localhost:8001

# ApiBrisas (.env)
APP_NAME="ApiBrisas"
APP_URL=http://localhost:8001
DB_CONNECTION=pgsql
DB_HOST=localhost
DB_PORT=5432
DB_DATABASE=apibrisas

# Redis Configuration
REDIS_HOST=localhost
REDIS_PORT=6379
CACHE_DRIVER=redis
SESSION_DRIVER=redis
```
</details>

<details>
<summary><strong>🔗 Integración entre Apps</strong></summary>

```php
// AdminCentral: Conectar con ApiBrisas
// config/services.php
'apibrisas' => [
    'url' => env('APIBRISAS_URL', 'http://localhost:8001'),
    'timeout' => 30,
],

// app/Services/TenantService.php
public function getAllTenants()
{
    $response = Http::timeout(30)
        ->get(config('services.apibrisas.url') . '/api/tenants');
    return $response->json();
}
```

```php
// ApiBrisas: CORS para AdminCentral
// config/cors.php
'allowed_origins' => [
    'http://localhost:8000',
    env('ADMIN_CENTRAL_URL'),
],
```
</details>

<details>
<summary><strong>🏢 Multi-Tenancy Workflow</strong></summary>

```bash
# 1. Crear tenant desde AdminCentral UI
# 2. AdminCentral llama a ApiBrisas API
POST http://localhost:8001/api/tenants
{
  "name": "New Company",
  "domain": "company.localhost", 
  "email": "admin@company.com"
}

# 3. ApiBrisas crea:
#    - Base de datos: tenant_uuid
#    - Dominio: company.localhost
#    - Usuario admin del tenant

# 4. Acceso al tenant:
http://company.localhost:8001
```
</details>

---

## 🛠️ **Customización y Extensión**

### 🎨 **Customizar Admin Central**

```bash
# Cambiar tema y colores
cd admincentral
# Editar: tailwind.config.js
# Editar: resources/css/app.css

# Agregar nuevos idiomas
# Crear: resources/lang/fr/
# Modificar: welcome.blade.php data attributes

# Personalizar landing page
# Editar: resources/views/welcome.blade.php
```

### 🏢 **Extender ApiBrisas**

```bash
# Agregar nuevo modelo multi-tenant
cd apibrisas
php artisan make:model Product -m
# Migración se crea en: database/migrations/tenant/

# Crear API controller
php artisan make:controller Api/ProductController --api

# Agregar rutas de tenant
# Editar: routes/tenant.php
```

### 🔧 **Configuración de Producción**

```bash
# Environment setup
cp production.env.example .env

# SSL Configuration
# Editar: docker/nginx/ssl.conf

# Database optimization
# Editar: config/database.php (connection pooling)

# Cache configuration
# Editar: config/cache.php (Redis clusters)
```

---

## 📈 **Casos de Uso**

### 🏭 **Proyectos Enterprise**
- **SaaS Platforms**: Multi-tenant desde el día uno
- **Enterprise Dashboards**: Con gestión de usuarios y roles  
- **API Marketplaces**: Backend escalable con frontend de gestión
- **White-label Solutions**: Rebrandeable y personalizable

### 🚀 **Startups y MVPs**
- **Rapid Prototyping**: Base sólida en minutos
- **Proof of Concepts**: Multi-tenancy funcional inmediatamente
- **Demo Platforms**: Para mostrar a inversores/clientes
- **Learning Projects**: Arquitectura enterprise real

### 🎓 **Educación y Training**
- **Bootcamps**: Proyecto real multi-tenant
- **University Projects**: Arquitectura compleja simplificada
- **Workshops**: Hands-on con tecnologías modernas
- **Certification Training**: Laravel, Docker, Multi-tenancy

---

## 🤝 **Contribuir al Scaffolding**

### 🌟 **¿Cómo Mejorar el Scaffolding?**

1. **🍴 Fork** del repositorio
2. **🌿 Feature branch** (`git checkout -b feature/new-component`)
3. **🧪 Test** en ambas aplicaciones
4. **📝 Update** documentation
5. **🚀 Pull Request** con descripción detallada

### 💡 **Ideas para Contribuciones**
- **🔐 OAuth2/SAML** integration
- **📱 Mobile App** React Native scaffold
- **☸️ Kubernetes** deployment configs  
- **📊 Monitoring** stack (Grafana, Prometheus)
- **🧪 Testing** framework improvements
- **🌍 More languages** support
- **🎨 UI themes** alternatives

---

## 📄 **Licencia y Soporte**

### 📜 **Licencia**
Este scaffolding es software propietario de **Brisask Organization**.
**© 2024 Brisask. Todos los derechos reservados.**

### 📞 **Soporte y Comunidad**
- **📧 Email**: scaffolding@brisask.com
- **💬 Discord**: [Brisask Developers](https://discord.gg/brisask-dev)
- **📚 Wiki**: [Scaffolding Documentation](https://docs.brisask.com/scaffolding)
- **🐛 Issues**: [GitHub Issues](https://github.com/Brisask/brisas-scaffolding/issues)
- **💡 Discussions**: [GitHub Discussions](https://github.com/Brisask/brisas-scaffolding/discussions)

### 🎯 **Roadmap Scaffolding**

#### **2024 Q2**
- [ ] 📱 **React Native Mobile** scaffold
- [ ] ☸️ **Kubernetes** deployment configs
- [ ] 🔐 **OAuth2** integration template
- [ ] 📊 **Monitoring Stack** (Grafana + Prometheus)

#### **2024 Q3**
- [ ] 🧪 **Automated Testing** pipeline
- [ ] 📈 **CI/CD** templates (GitHub Actions)
- [ ] 🌍 **Multi-language** support expansion
- [ ] 🎨 **Alternative UI** themes

#### **2024 Q4**  
- [ ] 🤖 **AI Integration** templates
- [ ] 🔄 **Event Sourcing** architecture option
- [ ] 🌐 **Multi-region** deployment guides
- [ ] 📚 **Video Tutorials** complete series

---

<div align="center">

### 🏗️ **¡Build Amazing Things with Brisas Scaffolding!**

**Tu próximo proyecto enterprise starts here** 🚀

[![⭐ Star](https://img.shields.io/github/stars/Brisask/brisas-scaffolding?style=social)](https://github.com/Brisask/brisas-scaffolding)
[![🍴 Fork](https://img.shields.io/github/forks/Brisask/brisas-scaffolding?style=social)](https://github.com/Brisask/brisas-scaffolding/fork)
[![💬 Discussions](https://img.shields.io/badge/-Join%20Discussion-blue?style=flat&logo=github)](https://github.com/Brisask/brisas-scaffolding/discussions)

**From Zero to Multi-Tenant Hero in Minutes!** ⚡

</div>