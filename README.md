# InterCommerce App - E-commerce MVP

Una aplicación móvil de E-commerce robusta, optimizada para rendimiento nativo y diseñada bajo principios de **Clean Architecture** que permiten su escalabilidad y mantenimiento a largo plazo.

## 📱 Características Principales

### Módulo A: Catálogo Móvil
- ✅ Visualización en Grid optimizado con `GridView.builder`
- ✅ **Shimmer/Skeletons** durante la carga de datos
- ✅ **Scroll Infinito** con paginación fluida (Lazy Loading)
- ✅ **Modo Offline** con caché local usando SQLite
- ✅ Búsqueda en tiempo real con debounce

### Módulo B: Detalle de Producto
- ✅ Navegación con **GoRouter**
- ✅ Caché de imágenes con `cached_network_image`
- ✅ Feedback visual al agregar al carrito
- ✅ Diseño responsive y optimizado

### Módulo C: Carrito de Compras
- ✅ Gestión de estado con **Riverpod**
- ✅ **Persistencia con SQLite** (el carrito sobrevive al cierre de la app)
- ✅ Lógica de negocio en la capa Domain (cálculo de totales, impuestos)
- ✅ Operaciones CRUD completas (agregar, eliminar, actualizar cantidad)

## 🏗️ Arquitectura

El proyecto implementa **Clean Architecture** con separación en 3 capas:

```
lib/
├── app/                    # Configuración global
│   ├── app.dart           # MaterialApp
│   ├── router.dart        # GoRouter
│   ├── di.dart            # GetIt DI
│   └── theme/             # Tema de la app
│
├── core/                   # Compartido
│   ├── constants/
│   ├── network/           # Dio Client
│   ├── error/             # Manejo de errores
│   ├── database/          # SQLite
│   ├── utils/             # Extensions, formatters
│   ├── widgets/           # Widgets compartidos
│   └── providers/         # Providers compartidos
│
└── features/              # Módulos por característica
    ├── catalog/
    │   ├── data/          # Datasources, Models, Repositories
    │   ├── domain/        # Entities, UseCases
    │   └── presentation/  # UI, Providers, State
    │
    ├── product_detail/
    └── cart/
```

### Capas de Clean Architecture

1. **Domain** (Independiente)
   - Entities: Objetos de negocio inmutables con `freezed`
   - Repositories: Contratos abstractos
   - UseCases: Lógica de negocio pura

2. **Data** (Implementación)
   - DataSources: Remote (API) y Local (SQLite)
   - Models: DTOs con serialización JSON
   - Mappers: Conversión Model ↔ Entity
   - Repository Implementations

3. **Presentation** (UI)
   - Pages: Pantallas de la app
   - Widgets: Componentes reutilizables
   - Providers: Estado con Riverpod
   - State: Estados inmutables con `freezed`

## 🛠️ Stack Tecnológico

### Estado y Navegación
- **Riverpod** (2.6.1) - Gestión de estado reactiva
- **GoRouter** (14.7.2) - Navegación declarativa

### Networking y Persistencia
- **Dio** (5.7.0) - Cliente HTTP con interceptores
- **SQLite** (2.4.1) - Base de datos local
- **Connectivity Plus** (6.1.1) - Detección de conectividad

### Inmutabilidad y Serialización
- **Freezed** (2.5.7) - Modelos inmutables
- **Json Serializable** (6.8.0) - Serialización automática

### UI y UX
- **Cached Network Image** (3.4.1) - Caché de imágenes
- **Shimmer** (3.0.0) - Efectos de carga

### Inyección de Dependencias
- **GetIt** (8.0.3) - Service Locator

### Programación Funcional
- **Dartz** (0.10.1) - Either, Option, etc.

## 🚀 Instalación y Ejecución

### Prerrequisitos
- Flutter SDK 3.9.2 o superior
- Dart SDK incluido con Flutter
- Android Studio / VS Code
- Emulador o dispositivo físico

### Paso 1: Instalar dependencias
```bash
flutter pub get
```

### Paso 2: Generar código (Freezed, JSON Serializable)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Paso 3: Ejecutar la aplicación
```bash
flutter run
```

## 📦 Gestión de Dependencias

### Inyección de Dependencias (GetIt)
Las dependencias se registran en `lib/app/di.dart`:
```dart
await setupDependencyInjection();
```

### Providers (Riverpod)
Los providers están organizados por feature:
- `catalogProvider` - Estado del catálogo
- `productDetailProvider` - Detalle de producto
- `cartProvider` - Estado del carrito

## 🗄️ Base de Datos

### Tablas SQLite

**products**
- Caché de productos del catálogo
- Permite funcionamiento offline

**cart**
- Persistencia del carrito de compras
- Sobrevive al cierre de la app

## 🌐 API

La app consume la API pública: **[FakeStoreAPI](https://fakestoreapi.com)**

Endpoints utilizados:
- `GET /products` - Lista de productos
- `GET /products/:id` - Detalle de producto

## 🧪 Características Técnicas Implementadas

### Resiliencia de Red
- ✅ Manejo centralizado de errores (Timeouts, 404, 500, sin conexión)
- ✅ Interceptores de Dio para logging y manejo de errores
- ✅ Fallback automático a caché cuando no hay conexión
- ✅ Indicador visual de modo offline

### Optimizaciones
- ✅ Scroll infinito con paginación
- ✅ Debounce en búsqueda (500ms)
- ✅ Caché de imágenes en disco
- ✅ Skeletons/Shimmer durante carga
- ✅ Build runner para generación de código

### UX/UI
- ✅ Material Design 3
- ✅ Tema personalizado
- ✅ Estados de carga, error, vacío
- ✅ Feedback visual y táctil
- ✅ Animaciones suaves
- ✅ Badge de contador en carrito

## 📝 Próximas Mejoras

- [ ] Tests unitarios y de integración
- [ ] Internacionalización (i18n)
- [ ] Modo oscuro
- [ ] Filtros y ordenamiento avanzado
- [ ] Wishlist / Favoritos
- [ ] Checkout completo
- [ ] Autenticación de usuarios

## 👨‍💻 Autor

Desarrollado para Interrapidísimo - Prueba Técnica

## 📄 Licencia

Este proyecto es un MVP para demostración y no tiene una licencia específica.
