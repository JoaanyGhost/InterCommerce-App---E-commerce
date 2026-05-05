# 📚 DOCUMENTACIÓN TÉCNICA COMPLETA - InterCommerce App

## 📋 ÍNDICE

1. [Arquitectura General](#arquitectura-general)
2. [Clean Architecture en Detalle](#clean-architecture-en-detalle)
3. [Librerías y Por Qué se Eligieron](#librerías-y-justificación)
4. [Riverpod - Gestión de Estado](#riverpod-gestión-de-estado)
5. [Flujo de Datos Completo](#flujo-de-datos-completo)
6. [Carga de Productos Paso a Paso](#carga-de-productos-paso-a-paso)
7. [Caché y Modo Offline](#caché-y-modo-offline)
8. [Navegación con GoRouter](#navegación-con-gorouter)
9. [Inyección de Dependencias](#inyección-de-dependencias)
10. [Manejo de Errores](#manejo-de-errores)

---

## 🏗️ ARQUITECTURA GENERAL

### ¿Qué es Clean Architecture?

Clean Architecture es un patrón de diseño que separa el código en **capas concéntricas**, donde:
- Las capas internas NO conocen a las externas
- Las capas externas SÍ conocen a las internas
- El flujo de dependencias apunta HACIA ADENTRO

**Beneficios:**
- ✅ Código testeable (cada capa se prueba independientemente)
- ✅ Independencia de frameworks (puedes cambiar Flutter por otra UI)
- ✅ Independencia de la base de datos (puedes cambiar SQLite por Hive)
- ✅ Independencia de la API (puedes cambiar el backend)
- ✅ Fácil mantenimiento y escalabilidad

### Estructura de Carpetas Explicada

```
lib/
├── app/                          # ⚙️ CONFIGURACIÓN GLOBAL
│   ├── app.dart                  # MaterialApp principal
│   ├── router.dart               # Configuración de rutas con GoRouter
│   ├── di.dart                   # Registro de dependencias con GetIt
│   └── theme/                    # Tema visual de la app
│       ├── colors.dart           # Paleta de colores
│       ├── text_styles.dart      # Estilos de texto
│       └── app_theme.dart        # ThemeData completo
│
├── core/                         # 🔧 CÓDIGO COMPARTIDO
│   ├── constants/                # Constantes globales
│   │   ├── api_constants.dart    # URLs, endpoints, timeouts
│   │   ├── storage_keys.dart     # Keys para SharedPrefs y DB
│   │   └── app_constants.dart    # Constantes de UI y mensajes
│   │
│   ├── network/                  # 🌐 NETWORKING
│   │   ├── dio_client.dart       # Cliente HTTP configurado
│   │   ├── interceptors.dart     # Logging y manejo de errores
│   │   └── network_info.dart     # Detección de conectividad
│   │
│   ├── error/                    # ❌ MANEJO DE ERRORES
│   │   ├── exceptions.dart       # Excepciones de la app
│   │   ├── failures.dart         # Failures (resultados de error)
│   │   └── error_mapper.dart     # Mapea Exceptions → Failures
│   │
│   ├── database/                 # 💾 BASE DE DATOS
│   │   ├── app_database.dart     # Configuración de SQLite
│   │   └── tables.dart           # Definición de tablas
│   │
│   ├── utils/                    # 🛠️ UTILIDADES
│   │   ├── extensions.dart       # Extensiones de String, double, etc.
│   │   ├── formatters.dart       # Formateo de moneda, fechas
│   │   └── debounce.dart         # Debounce para búsqueda
│   │
│   ├── widgets/                  # 🎨 WIDGETS REUTILIZABLES
│   │   ├── app_loader.dart       # Indicador de carga
│   │   ├── app_error_view.dart   # Vista de error
│   │   ├── empty_state.dart      # Estado vacío
│   │   └── shimmer/              # Efectos de carga
│   │       ├── product_card_shimmer.dart
│   │       └── list_shimmer.dart
│   │
│   └── providers/                # 🔌 PROVIDERS COMPARTIDOS
│       └── shared_providers.dart # DioClient, Database, NetworkInfo
│
└── features/                     # 🎯 MÓDULOS POR CARACTERÍSTICA
    ├── catalog/                  # 📦 MÓDULO CATÁLOGO
    │   ├── data/                 # CAPA DE DATOS
    │   │   ├── datasources/
    │   │   │   ├── catalog_remote_datasource.dart  # API
    │   │   │   └── catalog_local_datasource.dart   # SQLite
    │   │   ├── models/
    │   │   │   ├── product_model.dart              # DTO
    │   │   │   └── product_response_model.dart     # Response
    │   │   ├── mappers/
    │   │   │   └── product_mapper.dart             # Model ↔ Entity
    │   │   └── repositories/
    │   │       └── catalog_repository_impl.dart    # Implementación
    │   │
    │   ├── domain/               # CAPA DE DOMINIO
    │   │   ├── entities/
    │   │   │   └── product.dart                    # Entidad pura
    │   │   ├── repositories/
    │   │   │   └── catalog_repository.dart         # Contrato
    │   │   └── usecases/
    │   │       ├── get_products.dart               # Caso de uso
    │   │       └── search_products.dart            # Caso de uso
    │   │
    │   └── presentation/         # CAPA DE PRESENTACIÓN
    │       ├── providers/
    │       │   ├── catalog_provider.dart           # StateNotifier
    │       │   └── catalog_state.dart              # Estados
    │       ├── pages/
    │       │   └── catalog_page.dart               # Pantalla
    │       └── widgets/
    │           ├── product_grid.dart               # Grid
    │           ├── product_card.dart               # Tarjeta
    │           └── search_bar.dart                 # Búsqueda
    │
    ├── product_detail/           # 📄 MÓDULO DETALLE
    └── cart/                     # 🛒 MÓDULO CARRITO
```

---

## 🎯 CLEAN ARCHITECTURE EN DETALLE

### Las 3 Capas Explicadas

#### 1️⃣ **CAPA DE DOMINIO (Domain Layer)** - EL CORAZÓN

**Ubicación:** `lib/features/[feature]/domain/`

**¿Qué contiene?**
- **Entities**: Objetos de negocio puros (Product, CartItem)
- **Repositories**: Contratos (interfaces abstractas)
- **UseCases**: Lógica de negocio pura

**Características:**
- ❌ NO conoce Flutter
- ❌ NO conoce la API
- ❌ NO conoce la base de datos
- ✅ Solo contiene lógica de negocio
- ✅ Es 100% testeable

**Ejemplo - Entidad Product:**

```dart
// lib/features/catalog/domain/entities/product.dart
@freezed
class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
    ProductRating? rating,
  }) = _Product;
}
```

**¿Por qué usar @freezed?**
- Crea objetos **inmutables** (no se pueden modificar)
- Genera automáticamente: `copyWith`, `==`, `hashCode`, `toString`
- Hace el código más seguro y predecible

**Ejemplo - Repository (Contrato):**

```dart
// lib/features/catalog/domain/repositories/catalog_repository.dart
abstract class CatalogRepository {
  // Esto es solo un CONTRATO, no la implementación
  Future<Either<Failure, List<Product>>> getProducts({
    required int page,
    int? limit,
  });
  
  Future<Either<Failure, List<Product>>> searchProducts(String query);
  Future<Either<Failure, List<Product>>> getCachedProducts();
}
```

**¿Qué es Either<Failure, List<Product>>?**
- Es un tipo de dato de programación funcional (librería `dartz`)
- Puede contener DOS valores: `Left` (error) o `Right` (éxito)
- `Left(Failure)` → Hubo un error
- `Right(List<Product>)` → Operación exitosa con datos

**Ejemplo - UseCase:**

```dart
// lib/features/catalog/domain/usecases/get_products.dart
class GetProducts {
  final CatalogRepository repository;

  GetProducts(this.repository);

  Future<Either<Failure, List<Product>>> call({
    required int page,
    int? limit,
  }) async {
    return await repository.getProducts(page: page, limit: limit);
  }
}
```

**¿Por qué UseCases?**
- Cada UseCase hace UNA sola cosa (Single Responsibility)
- Se pueden combinar (ej: GetProducts + ValidateUser)
- Son fáciles de testear
- La UI no conoce de dónde vienen los datos

---

#### 2️⃣ **CAPA DE DATOS (Data Layer)** - LA IMPLEMENTACIÓN

**Ubicación:** `lib/features/[feature]/data/`

**¿Qué contiene?**
- **DataSources**: Obtiene datos (API, DB, Cache)
- **Models**: DTOs para serialización JSON
- **Mappers**: Convierte Model ↔ Entity
- **Repository Implementation**: Implementa el contrato

**Flujo de Datos:**

```
API/DB → DataSource → Model → Mapper → Entity → UseCase → UI
```

**A. DataSources - Obtiene los datos crudos**

```dart
// lib/features/catalog/data/datasources/catalog_remote_datasource.dart
abstract class CatalogRemoteDataSource {
  Future<List<ProductModel>> getProducts({required int page, int? limit});
}

class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  final DioClient client;

  @override
  Future<List<ProductModel>> getProducts({
    required int page,
    int? limit,
  }) async {
    final pageLimit = limit ?? ApiConstants.pageSize;
    final skip = page * pageLimit;
    
    final response = await client.get(
      ApiConstants.productsEndpoint,
      queryParameters: {
        'limit': pageLimit,
        'skip': skip,
      },
    );

    if (response.statusCode == 200) {
      final data = response.data as Map<String, dynamic>;
      final List<dynamic> products = data['products'] ?? [];
      return products.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      throw ServerException('Failed to fetch products');
    }
  }
}
```

**¿Cómo funciona?**
1. Recibe `page` y `limit`
2. Calcula `skip` (cuántos productos saltar)
3. Hace una petición GET a la API
4. Parsea el JSON a una lista de `ProductModel`
5. Si falla, lanza una excepción

**B. Models - DTOs para JSON**

```dart
// lib/features/catalog/data/models/product_model.dart
@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required int id,
    required String title,
    required double price,
    required String description,
    required String category,
    @JsonKey(name: 'thumbnail') required String image, // Mapea 'thumbnail' → 'image'
    double? rating,
    String? brand,
    int? stock,
    @JsonKey(name: 'discountPercentage') double? discountPercentage,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json); // Generado por json_serializable
}
```

**¿Por qué Models separados de Entities?**
- Los Models conocen el formato de la API (JSON)
- Las Entities son puras y no dependen de la API
- Si la API cambia, solo cambias el Model, no la Entity

**C. Mappers - Convierte entre capas**

```dart
// lib/features/catalog/data/mappers/product_mapper.dart
class ProductMapper {
  static Product toEntity(ProductModel model) {
    return Product(
      id: model.id,
      title: model.title,
      price: model.price,
      description: model.description,
      category: model.category,
      image: model.image,
      rating: model.rating != null
          ? ProductRating(rate: model.rating!, count: 0)
          : null,
    );
  }

  static ProductModel toModel(Product entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      price: entity.price,
      description: entity.description,
      category: entity.category,
      image: entity.image,
      rating: entity.rating?.rate,
    );
  }
}
```

**¿Por qué Mappers?**
- Mantiene las capas desacopladas
- Centraliza la lógica de conversión
- Fácil de mantener cuando cambia el formato

**D. Repository Implementation - Orquesta todo**

```dart
// lib/features/catalog/data/repositories/catalog_repository_impl.dart
class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource remoteDataSource;
  final CatalogLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  @override
  Future<Either<Failure, List<Product>>> getProducts({
    required int page,
    int? limit,
  }) async {
    try {
      // 1. Verifica conectividad
      final isConnected = await networkInfo.isConnected;

      if (isConnected) {
        // 2. Obtiene de la API
        final remoteProducts = await remoteDataSource.getProducts(
          page: page,
          limit: limit,
        );

        // 3. Guarda en caché
        await localDataSource.cacheProducts(remoteProducts);

        // 4. Mapea a entities
        return Right(ProductMapper.toEntityList(remoteProducts));
      } else {
        // 5. Si no hay internet, usa caché
        return await getCachedProducts();
      }
    } on ServerException catch (e) {
      // 6. Si falla, intenta caché como fallback
      try {
        final cachedProducts = await localDataSource.getCachedProducts();
        if (cachedProducts.isNotEmpty) {
          return Right(ProductMapper.toEntityList(cachedProducts));
        }
      } catch (_) {}
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }
}
```

**Flujo explicado:**
1. ¿Hay internet? → Usa API y guarda en caché
2. ¿No hay internet? → Usa caché
3. ¿Falla la API? → Intenta caché como fallback
4. Siempre retorna `Either<Failure, List<Product>>`

---

#### 3️⃣ **CAPA DE PRESENTACIÓN (Presentation Layer)** - LA UI

**Ubicación:** `lib/features/[feature]/presentation/`

**¿Qué contiene?**
- **Providers**: Gestión de estado con Riverpod
- **States**: Estados de la UI (loading, loaded, error)
- **Pages**: Pantallas completas
- **Widgets**: Componentes reutilizables

---

## 📦 LIBRERÍAS Y JUSTIFICACIÓN

### Estado y Arquitectura

#### 1. **Riverpod** (2.6.1)
```yaml
flutter_riverpod: ^2.6.1
riverpod_annotation: ^2.6.1
riverpod_generator: ^2.6.2
```

**¿Qué es?**
Sistema de gestión de estado reactivo y type-safe.

**¿Por qué Riverpod y no otros?**

| Librería | Pros | Contras | ¿Por qué NO? |
|----------|------|---------|--------------|
| **Provider** | Simple, oficial | No es type-safe | Riverpod lo mejora |
| **BLoC** | Potente, testeable | Verboso, curva de aprendizaje | Demasiado boilerplate |
| **GetX** | Todo-en-uno | "Magia negra", no testeable | Anti-patrón |
| **MobX** | Reactivo | Dependencia de code generation | Menos usado |
| **Riverpod** ✅ | Type-safe, testeable, sin BuildContext | Ninguno | **ELEGIDO** |

**Ventajas de Riverpod:**
- ✅ No necesita `BuildContext`
- ✅ Detecta errores en compilación
- ✅ Auto-dispose de recursos
- ✅ Combinable y modular
- ✅ Fácil de testear

#### 2. **Freezed** (2.5.7)
```yaml
freezed: ^2.5.7
freezed_annotation: ^2.4.4
```

**¿Qué hace?**
Genera código para:
- Clases inmutables
- `copyWith()` automático
- `==` y `hashCode`
- Uniones de tipos (sealed classes)

**Ejemplo sin Freezed:**
```dart
class Product {
  final int id;
  final String title;
  final double price;

  Product({required this.id, required this.title, required this.price});

  Product copyWith({int? id, String? title, double? price}) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product &&
        other.id == id &&
        other.title == title &&
        other.price == price;
  }

  @override
  int get hashCode => id.hashCode ^ title.hashCode ^ price.hashCode;
}
```

**Ejemplo CON Freezed:**
```dart
@freezed
class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    required double price,
  }) = _Product;
}
```

**¡TODO lo anterior se genera automáticamente!** 🎉

#### 3. **Dartz** (0.10.1)
```yaml
dartz: ^0.10.1
```

**¿Qué es?**
Librería de programación funcional.

**Tipos importantes:**

**A. Either<L, R>** - Para manejar errores
```dart
Either<Failure, List<Product>> result = await getProducts();

result.fold(
  (failure) => print('Error: ${failure.message}'), // Left
  (products) => print('Éxito: ${products.length}'), // Right
);
```

**¿Por qué NO usar try-catch?**
```dart
// ❌ Con try-catch
try {
  final products = await getProducts();
  // ¿Y si quiero retornar el error?
} catch (e) {
  // ¿Cómo lo paso a la UI?
}

// ✅ Con Either
final result = await getProducts();
return result; // Retorna error O éxito
```

**B. Unit** - Representa "nada"
```dart
Future<Either<Failure, Unit>> addToCart(CartItem item);
// Unit = operación exitosa sin datos de retorno
```

### Navegación

#### 4. **GoRouter** (14.7.2)
```yaml
go_router: ^14.7.2
```

**¿Qué es?**
Sistema de navegación declarativo basado en URLs.

**¿Por qué GoRouter y no Navigator?**

| Característica | Navigator | GoRouter |
|----------------|-----------|----------|
| Navegación declarativa | ❌ | ✅ |
| Deep linking | Manual | Automático |
| URLs amigables | ❌ | ✅ |
| Redirecciones | Manual | Declarativo |
| Type-safe | ❌ | ✅ |

**Ejemplo:**
```dart
// lib/app/router.dart
final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const CatalogPage(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ProductDetailPage(productId: id);
      },
    ),
  ],
);

// Uso
context.push('/product/123'); // Navega a detalle del producto 123
```

### Networking

#### 5. **Dio** (5.7.0)
```yaml
dio: ^5.7.0
```

**¿Qué es?**
Cliente HTTP potente con interceptores.

**¿Por qué Dio y no http?**

| Característica | http | Dio |
|----------------|------|-----|
| Interceptores | ❌ | ✅ |
| Timeouts | Manual | Integrado |
| Retry automático | ❌ | ✅ |
| Form data | Manual | Integrado |
| Download progress | ❌ | ✅ |

**Configuración:**
```dart
// lib/core/network/dio_client.dart
class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 30),
      ),
    );

    _dio.interceptors.addAll([
      LoggingInterceptor(), // Logs de requests
      ErrorInterceptor(),   // Manejo de errores
    ]);
  }
}
```

**Interceptores:**
```dart
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🚀 REQUEST[${options.method}] => ${options.path}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ RESPONSE[${response.statusCode}]');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ ERROR[${err.response?.statusCode}]');
    super.onError(err, handler);
  }
}
```

#### 6. **connectivity_plus** (6.1.1)
```yaml
connectivity_plus: ^6.1.1
```

**¿Qué hace?**
Detecta si hay conexión a internet.

**Implementación:**
```dart
// lib/core/network/network_info.dart
class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.mobile) ||
        result.contains(ConnectivityResult.wifi) ||
        result.contains(ConnectivityResult.ethernet);
  }

  @override
  Stream<bool> get onConnectivityChanged {
    return connectivity.onConnectivityChanged.map((results) {
      return results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.wifi);
    });
  }
}
```

**Uso en Repository:**
```dart
final isConnected = await networkInfo.isConnected;
if (isConnected) {
  // Usa API
} else {
  // Usa caché
}
```

### Persistencia

#### 7. **SQLite** (2.4.1)
```yaml
sqflite: ^2.4.1
```

**¿Qué es?**
Base de datos SQL local.

**¿Por qué SQLite y no otras?**

| DB | Pros | Contras | Uso |
|----|------|---------|-----|
| **SharedPreferences** | Simple | Solo key-value | Settings |
| **Hive** | Rápido | NoSQL | Caché simple |
| **SQLite** ✅ | Relacional, queries | Setup inicial | **ELEGIDO** |
| **Isar** | Muy rápido | Nuevo | Alternativa |

**Definición de tablas:**
```dart
// lib/core/database/app_database.dart
Future<void> _onCreate(Database db, int version) async {
  await db.execute('''
    CREATE TABLE products (
      id INTEGER PRIMARY KEY,
      title TEXT NOT NULL,
      price REAL NOT NULL,
      description TEXT,
      category TEXT,
      image TEXT,
      rating_rate REAL,
      cached_at TEXT NOT NULL
    )
  ''');

  await db.execute('''
    CREATE TABLE cart (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      product_id INTEGER NOT NULL,
      title TEXT NOT NULL,
      price REAL NOT NULL,
      image TEXT,
      quantity INTEGER NOT NULL,
      UNIQUE(product_id)
    )
  ''');
}
```

**CRUD Operations:**
```dart
// INSERT
await db.insert('products', productMap);

// SELECT
final List<Map<String, dynamic>> maps = await db.query('products');

// UPDATE
await db.update('products', productMap, where: 'id = ?', whereArgs: [id]);

// DELETE
await db.delete('products', where: 'id = ?', whereArgs: [id]);
```

### UI

#### 8. **cached_network_image** (3.4.1)
```yaml
cached_network_image: ^3.4.1
```

**¿Qué hace?**
Descarga y cachea imágenes automáticamente.

**Sin caché:**
```dart
Image.network('https://...') // Descarga SIEMPRE
```

**Con caché:**
```dart
CachedNetworkImage(
  imageUrl: 'https://...',
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
// Primera vez: descarga
// Segunda vez: usa caché (RÁPIDO ⚡)
```

#### 9. **shimmer** (3.0.0)
```yaml
shimmer: ^3.0.0
```

**¿Qué hace?**
Crea efectos de carga animados.

**Ejemplo:**
```dart
Shimmer.fromColors(
  baseColor: Colors.grey[300]!,
  highlightColor: Colors.grey[100]!,
  child: Container(
    height: 150,
    color: Colors.white,
  ),
)
```

### DI

#### 10. **GetIt** (8.0.3)
```yaml
get_it: ^8.0.3
```

**¿Qué es?**
Service Locator para inyección de dependencias.

**Configuración:**
```dart
// lib/app/di.dart
final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // Singletons
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(Connectivity()));
}
```

**Uso:**
```dart
final client = getIt<DioClient>();
final db = getIt<AppDatabase>();
```

**¿Por qué NO usar `new` directamente?**
```dart
// ❌ Acoplado
final dataSource = CatalogRemoteDataSourceImpl(DioClient());

// ✅ Desacoplado (fácil de testear)
final dataSource = CatalogRemoteDataSourceImpl(getIt<DioClient>());
```

---

## 🔄 RIVERPOD - GESTIÓN DE ESTADO

### ¿Qué es un Provider?

Un **Provider** es un contenedor de estado que:
- Guarda un valor
- Notifica cuando cambia
- Se destruye automáticamente

### Tipos de Providers

#### 1. **Provider** - Valor inmutable
```dart
final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});
```

#### 2. **StateProvider** - Valor mutable simple
```dart
final counterProvider = StateProvider<int>((ref) => 0);

// Leer
final count = ref.watch(counterProvider);

// Escribir
ref.read(counterProvider.notifier).state++;
```

#### 3. **StateNotifierProvider** - Estado complejo
```dart
final catalogProvider = StateNotifierProvider<CatalogNotifier, CatalogState>((ref) {
  return CatalogNotifier(
    getProductsUseCase: ref.watch(getProductsUseCaseProvider),
  );
});
```

#### 4. **FutureProvider** - Datos asíncronos
```dart
final isConnectedProvider = FutureProvider<bool>((ref) async {
  final networkInfo = ref.watch(networkInfoProvider);
  return networkInfo.isConnected;
});
```

### StateNotifier Explicado

**StateNotifier** gestiona un estado y notifica cambios.

```dart
// lib/features/catalog/presentation/providers/catalog_provider.dart
class CatalogNotifier extends StateNotifier<CatalogState> {
  final GetProducts getProductsUseCase;

  CatalogNotifier({required this.getProductsUseCase})
      : super(const CatalogState.initial());

  Future<void> loadProducts({bool refresh = false}) async {
    // 1. Cambia estado a "loading"
    if (refresh) {
      state = const CatalogState.loading();
    }

    // 2. Ejecuta UseCase
    final result = await getProductsUseCase(page: 0, limit: 10);

    // 3. Actualiza estado según resultado
    result.fold(
      (failure) => state = CatalogState.error(failure: failure),
      (products) => state = CatalogState.loaded(
        products: products,
        hasMore: true,
        currentPage: 0,
      ),
    );
  }
}
```

### Estados con Freezed

```dart
// lib/features/catalog/presentation/providers/catalog_state.dart
@freezed
class CatalogState with _$CatalogState {
  const factory CatalogState.initial() = _Initial;
  const factory CatalogState.loading() = _Loading;
  const factory CatalogState.loaded({
    required List<Product> products,
    @Default(false) bool hasMore,
    @Default(0) int currentPage,
  }) = _Loaded;
  const factory CatalogState.error({required Failure failure}) = _Error;
}
```

### Consumir el Provider en la UI

```dart
class CatalogPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(catalogProvider);

    return state.when(
      initial: () => Text('Inicializando...'),
      loading: () => CircularProgressIndicator(),
      loaded: (products, hasMore, page) => ProductGrid(products: products),
      error: (failure) => Text('Error: ${failure.message}'),
    );
  }
}
```

**`ref.watch` vs `ref.read`:**

```dart
// watch: Escucha cambios (reconstruye el widget)
final state = ref.watch(catalogProvider);

// read: No escucha cambios (para callbacks)
onPressed: () {
  ref.read(catalogProvider.notifier).loadProducts();
}
```

---

## 📊 FLUJO DE DATOS COMPLETO

### Flujo de Carga de Productos

```
┌─────────────────────────────────────────────────────────────────┐
│                        1. USUARIO ABRE LA APP                    │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                  2. MAIN.DART - INICIALIZACIÓN                   │
├─────────────────────────────────────────────────────────────────┤
│  void main() async {                                             │
│    await setupDependencyInjection(); // Registra dependencias    │
│    runApp(ProviderScope(child: InterCommerceApp()));            │
│  }                                                               │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                    3. ROUTER CARGA CATALOG_PAGE                  │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                 4. CATALOG_PAGE - INITSTATE                      │
├─────────────────────────────────────────────────────────────────┤
│  @override                                                       │
│  void initState() {                                              │
│    WidgetsBinding.instance.addPostFrameCallback((_) {           │
│      ref.read(catalogProvider.notifier).loadProducts(           │
│        refresh: true                                             │
│      );                                                          │
│    });                                                           │
│  }                                                               │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│            5. CATALOG_NOTIFIER.LOADPRODUCTS()                    │
├─────────────────────────────────────────────────────────────────┤
│  state = CatalogState.loading(); // UI muestra loading          │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                  6. GET_PRODUCTS USE CASE                        │
├─────────────────────────────────────────────────────────────────┤
│  final result = await getProductsUseCase(page: 0, limit: 10);  │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│              7. CATALOG_REPOSITORY_IMPL                          │
├─────────────────────────────────────────────────────────────────┤
│  final isConnected = await networkInfo.isConnected;             │
│  if (isConnected) {                                              │
│    // Ir a paso 8                                                │
│  } else {                                                        │
│    // Ir a paso 12                                               │
│  }                                                               │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│          8. CATALOG_REMOTE_DATASOURCE (API)                      │
├─────────────────────────────────────────────────────────────────┤
│  final response = await client.get(                              │
│    '/products',                                                  │
│    queryParameters: {'limit': 10, 'skip': 0}                    │
│  );                                                              │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                  9. DIO CLIENT + INTERCEPTORS                    │
├─────────────────────────────────────────────────────────────────┤
│  🚀 REQUEST[GET] => /products?limit=10&skip=0                   │
│  ...                                                             │
│  ✅ RESPONSE[200] => {products: [...], total: 100}              │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│               10. PARSE JSON TO PRODUCT_MODEL                    │
├─────────────────────────────────────────────────────────────────┤
│  final products = data['products']                               │
│    .map((json) => ProductModel.fromJson(json))                  │
│    .toList();                                                    │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│            11. CATALOG_LOCAL_DATASOURCE - CACHE                  │
├─────────────────────────────────────────────────────────────────┤
│  await localDataSource.cacheProducts(products);                  │
│  // Guarda en SQLite para modo offline                          │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                12. PRODUCT_MAPPER - MODEL TO ENTITY              │
├─────────────────────────────────────────────────────────────────┤
│  final entities = ProductMapper.toEntityList(products);         │
│  return Right(entities); // Retorna éxito                       │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│          13. CATALOG_NOTIFIER - ACTUALIZA ESTADO                 │
├─────────────────────────────────────────────────────────────────┤
│  result.fold(                                                    │
│    (failure) => state = CatalogState.error(...),                │
│    (products) => state = CatalogState.loaded(                   │
│      products: products,                                         │
│      hasMore: true,                                              │
│      currentPage: 0,                                             │
│    ),                                                            │
│  );                                                              │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│              14. UI SE RECONSTRUYE AUTOMÁTICAMENTE               │
├─────────────────────────────────────────────────────────────────┤
│  state.when(                                                     │
│    loading: () => ListShimmer(),                                │
│    loaded: (products, _, __) => ProductGrid(products),          │
│    error: (failure) => AppErrorView(message),                   │
│  );                                                              │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                   15. USUARIO VE LOS PRODUCTOS                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔍 CARGA DE PRODUCTOS PASO A PASO

### Paso 1: Usuario Abre la App

```dart
// lib/main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Registra todas las dependencias (DioClient, Database, etc.)
  await setupDependencyInjection();
  
  runApp(
    const ProviderScope( // Necesario para Riverpod
      child: InterCommerceApp(),
    ),
  );
}
```

### Paso 2: Router Navega a CatalogPage

```dart
// lib/app/router.dart
final appRouter = GoRouter(
  initialLocation: '/', // Primera ruta
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const CatalogPage(),
    ),
  ],
);
```

### Paso 3: CatalogPage Inicia

```dart
// lib/features/catalog/presentation/pages/catalog_page.dart
class CatalogPage extends ConsumerStatefulWidget {
  @override
  ConsumerState<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends ConsumerState<CatalogPage> {
  @override
  void initState() {
    super.initState();
    
    // Espera a que el widget esté construido
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Inicia la carga de productos
      ref.read(catalogProvider.notifier).loadProducts(refresh: true);
    });
  }
}
```

**¿Por qué `addPostFrameCallback`?**
- `initState` se ejecuta ANTES de que el widget esté construido
- No puedes acceder a `ref` en `initState` directamente
- `addPostFrameCallback` espera a que termine el build

### Paso 4: CatalogNotifier.loadProducts()

```dart
Future<void> loadProducts({bool refresh = false}) async {
  // 1. Si es refresh, muestra loading completo
  if (refresh) {
    state = const CatalogState.loading(); // UI muestra shimmer
  } else {
    // Si no, muestra "cargando más" al final de la lista
    state.whenOrNull(
      loaded: (products, hasMore, currentPage) {
        state = CatalogState.loadingMore(products: products);
      },
    );
  }

  // 2. Calcula la página actual
  final currentPage = state.maybeWhen(
    loaded: (_, __, page) => page,
    orElse: () => 0, // Primera carga
  );

  final page = refresh ? 0 : currentPage + 1;

  // 3. Llama al UseCase
  final result = await getProductsUseCase(
    page: page,
    limit: 10,
  );

  // 4. Actualiza el estado según el resultado
  result.fold(
    (failure) {
      state = CatalogState.error(failure: failure);
    },
    (newProducts) {
      // Obtiene productos actuales (si hay)
      final currentProducts = state.maybeWhen(
        loadingMore: (products) => products,
        orElse: () => <Product>[],
      );

      // Combina productos
      final allProducts = refresh
          ? newProducts // Si es refresh, reemplaza todo
          : [...currentProducts, ...newProducts]; // Si no, agrega al final

      // Actualiza estado a "loaded"
      state = CatalogState.loaded(
        products: allProducts,
        hasMore: newProducts.length >= 10, // Si trajo 10, hay más
        currentPage: page,
      );
    },
  );
}
```

### Paso 5: GetProducts UseCase

```dart
// lib/features/catalog/domain/usecases/get_products.dart
class GetProducts {
  final CatalogRepository repository;

  Future<Either<Failure, List<Product>>> call({
    required int page,
    int? limit,
  }) async {
    // Simplemente delega al repository
    return await repository.getProducts(page: page, limit: limit);
  }
}
```

**¿Por qué un UseCase tan simple?**
- Encapsula la lógica de negocio
- Fácil de testear
- Se puede combinar con otros UseCases

### Paso 6: CatalogRepositoryImpl

```dart
@override
Future<Either<Failure, List<Product>>> getProducts({
  required int page,
  int? limit,
}) async {
  try {
    // 1. Verifica conectividad
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      // 2. HAY INTERNET: Obtiene de la API
      print('🌐 Obteniendo productos de la API...');
      
      final remoteProducts = await remoteDataSource.getProducts(
        page: page,
        limit: limit,
      );

      // 3. Guarda en caché para uso posterior
      print('💾 Guardando en caché...');
      await localDataSource.cacheProducts(remoteProducts);

      // 4. Convierte Models a Entities
      return Right(ProductMapper.toEntityList(remoteProducts));
    } else {
      // 5. NO HAY INTERNET: Obtiene del caché
      print('📦 Sin internet, usando caché...');
      return await getCachedProducts();
    }
  } on ServerException catch (e) {
    // 6. FALLA LA API: Intenta caché como fallback
    print('❌ Error en API, intentando caché...');
    try {
      final cachedProducts = await localDataSource.getCachedProducts();
      if (cachedProducts.isNotEmpty) {
        print('✅ Usando caché como fallback');
        return Right(ProductMapper.toEntityList(cachedProducts));
      }
    } catch (_) {}
    
    // 7. Mapea la excepción a un Failure
    return Left(ErrorMapper.mapExceptionToFailure(e));
  } catch (e) {
    // 8. Error desconocido
    return Left(Failure.unknown(message: e.toString()));
  }
}
```

**Estrategia de Caché:**
1. ¿Hay internet? → API + Guardar en caché
2. ¿No hay internet? → Caché
3. ¿Falla la API? → Caché como fallback

### Paso 7: CatalogRemoteDataSource (API)

```dart
@override
Future<List<ProductModel>> getProducts({
  required int page,
  int? limit,
}) async {
  try {
    // 1. Calcula paginación
    final pageLimit = limit ?? 10;
    final skip = page * pageLimit; // Página 0: skip=0, Página 1: skip=10

    // 2. Hace request a la API
    final response = await client.get(
      '/products',
      queryParameters: {
        'limit': pageLimit,
        'skip': skip,
      },
    );

    // 3. Verifica status code
    if (response.statusCode == 200) {
      // 4. Parsea JSON
      final data = response.data as Map<String, dynamic>;
      final List<dynamic> products = data['products'] ?? [];
      
      // 5. Convierte a ProductModel
      return products
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } else {
      throw ServerException('Failed to fetch products');
    }
  } catch (e) {
    if (e is ServerException) rethrow;
    throw ServerException(e.toString());
  }
}
```

**Request real:**
```
GET https://dummyjson.com/products?limit=10&skip=0

Response:
{
  "products": [
    {
      "id": 1,
      "title": "iPhone 9",
      "price": 549,
      "description": "An apple mobile...",
      "category": "smartphones",
      "thumbnail": "https://...",
      "rating": 4.69
    },
    ...
  ],
  "total": 100,
  "skip": 0,
  "limit": 10
}
```

### Paso 8: ProductModel.fromJson()

```dart
// Generado automáticamente por json_serializable
factory ProductModel.fromJson(Map<String, dynamic> json) {
  return ProductModel(
    id: json['id'] as int,
    title: json['title'] as String,
    price: (json['price'] as num).toDouble(),
    description: json['description'] as String,
    category: json['category'] as String,
    image: json['thumbnail'] as String, // thumbnail → image
    rating: json['rating'] as double?,
  );
}
```

### Paso 9: Guardar en Caché (SQLite)

```dart
// lib/features/catalog/data/datasources/catalog_local_datasource.dart
@override
Future<void> cacheProducts(List<ProductModel> products) async {
  try {
    final db = await database.database;
    final batch = db.batch();

    // 1. Borra caché anterior
    batch.delete('products');

    // 2. Inserta nuevos productos
    for (final product in products) {
      batch.insert(
        'products',
        {
          'id': product.id,
          'title': product.title,
          'price': product.price,
          'description': product.description,
          'category': product.category,
          'image': product.image,
          'rating_rate': product.rating,
          'cached_at': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    // 3. Ejecuta todo en una transacción
    await batch.commit(noResult: true);
    print('💾 ${products.length} productos guardados en caché');
  } catch (e) {
    throw CacheException('Failed to cache products: $e');
  }
}
```

### Paso 10: Mapper - Model to Entity

```dart
static Product toEntity(ProductModel model) {
  return Product(
    id: model.id,
    title: model.title,
    price: model.price,
    description: model.description,
    category: model.category,
    image: model.image,
    rating: model.rating != null
        ? ProductRating(rate: model.rating!, count: 0)
        : null,
  );
}
```

**¿Por qué mapear?**
- `ProductModel` conoce JSON y la API
- `Product` (Entity) es puro, solo negocio
- Desacoplamiento total

### Paso 11: Retorno a CatalogNotifier

```dart
result.fold(
  (failure) {
    // Si hay error, actualiza estado a error
    state = CatalogState.error(failure: failure);
  },
  (newProducts) {
    // Si hay éxito, actualiza estado a loaded
    final currentProducts = state.maybeWhen(
      loadingMore: (products) => products,
      orElse: () => <Product>[],
    );

    final allProducts = refresh
        ? newProducts
        : [...currentProducts, ...newProducts];

    state = CatalogState.loaded(
      products: allProducts,
      hasMore: newProducts.length >= 10,
      currentPage: page,
    );
  },
);
```

### Paso 12: UI se Reconstruye

```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final state = ref.watch(catalogProvider);

  return state.when(
    initial: () => const Center(child: Text('Inicializando...')),
    
    loading: () => const ListShimmer(), // Muestra shimmer
    
    loadingMore: (products) => ProductGrid(
      products: products,
      hasMore: true,
      onLoadMore: () {
        ref.read(catalogProvider.notifier).loadProducts();
      },
    ),
    
    loaded: (products, hasMore, _) => ProductGrid(
      products: products,
      hasMore: hasMore,
      onLoadMore: () {
        if (hasMore) {
          ref.read(catalogProvider.notifier).loadProducts();
        }
      },
    ),
    
    error: (failure, cachedProducts) => AppErrorView(
      message: failure.message,
      onRetry: () {
        ref.read(catalogProvider.notifier).loadProducts(refresh: true);
      },
    ),
    
    searching: (query, results) => ProductGrid(
      products: results,
      hasMore: false,
      onLoadMore: () {},
    ),
  );
}
```

**`state.when` explicado:**
- Es un switch type-safe generado por Freezed
- Te obliga a manejar TODOS los casos
- No puede haber estados sin manejar

---

## 📴 CACHÉ Y MODO OFFLINE

### Estrategia de Caché Offline-First

```
┌─────────────────────────────────────────────────┐
│           FLUJO DE CACHÉ OFFLINE-FIRST           │
└─────────────────────────────────────────────────┘

1. Usuario hace request
        │
        ▼
2. ¿Hay internet?
        │
   ┌────┴────┐
   │   SÍ    │   NO
   │         │
   ▼         ▼
3. API    4. CACHÉ
   │         │
   ▼         │
5. Guarda   │
   en caché │
   │         │
   └────┬────┘
        │
        ▼
6. Retorna datos al usuario
```

### Implementación Detallada

```dart
if (isConnected) {
  // ESCENARIO 1: HAY INTERNET
  try {
    // 1. Obtiene de API
    final remoteProducts = await remoteDataSource.getProducts(...);
    
    // 2. Guarda en caché
    await localDataSource.cacheProducts(remoteProducts);
    
    // 3. Retorna datos frescos
    return Right(ProductMapper.toEntityList(remoteProducts));
  } catch (e) {
    // 4. Si falla API, usa caché como fallback
    final cachedProducts = await localDataSource.getCachedProducts();
    if (cachedProducts.isNotEmpty) {
      return Right(ProductMapper.toEntityList(cachedProducts));
    }
    return Left(ServerFailure());
  }
} else {
  // ESCENARIO 2: NO HAY INTERNET
  // Obtiene directamente del caché
  final cachedProducts = await localDataSource.getCachedProducts();
  if (cachedProducts.isNotEmpty) {
    return Right(ProductMapper.toEntityList(cachedProducts));
  }
  return Left(NetworkFailure());
}
```

### Indicador Visual de Caché

```dart
// lib/features/catalog/presentation/pages/catalog_page.dart
error: (failure, cachedProducts) {
  // Si hay productos en caché, muéstralos con advertencia
  if (cachedProducts != null && cachedProducts.isNotEmpty) {
    return Column(
      children: [
        // Banner de aviso
        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.orange[100],
          child: Row(
            children: [
              const Icon(Icons.cloud_off, size: 20),
              const SizedBox(width: 8),
              Text('Sin conexión. Mostrando caché'),
            ],
          ),
        ),
        // Lista de productos
        Expanded(
          child: ProductGrid(products: cachedProducts),
        ),
      ],
    );
  }
  
  // Si no hay caché, muestra error
  return AppErrorView(message: failure.message);
},
```

---

## 🧭 NAVEGACIÓN CON GOROUTER

### Definición de Rutas

```dart
// lib/app/router.dart
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Ruta principal
    GoRoute(
      path: '/',
      name: 'catalog',
      builder: (context, state) => const CatalogPage(),
    ),
    
    // Ruta con parámetro
    GoRoute(
      path: '/product/:id',
      name: 'productDetail',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return ProductDetailPage(productId: id);
      },
    ),
    
    // Ruta simple
    GoRoute(
      path: '/cart',
      name: 'cart',
      builder: (context, state) => const CartPage(),
    ),
  ],
  
  // Error 404
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        children: [
          Icon(Icons.error_outline, size: 80),
          Text('Página no encontrada'),
          ElevatedButton(
            onPressed: () => context.go('/'),
            child: Text('Ir al inicio'),
          ),
        ],
      ),
    ),
  ),
);
```

### Navegación

```dart
// Push (agrega a stack)
context.push('/product/123');

// Go (reemplaza ruta actual)
context.go('/cart');

// Go with named route
context.goNamed('productDetail', pathParameters: {'id': '123'});

// Pop (volver atrás)
context.pop();

// Can Pop (verificar si se puede volver)
if (context.canPop()) {
  context.pop();
}
```

### Helpers de Rutas

```dart
// lib/app/router.dart
class AppRoutes {
  static const String catalog = '/';
  static const String productDetail = '/product/:id';
  static const String cart = '/cart';

  static String productDetailPath(int id) => '/product/$id';
}

// Uso
context.push(AppRoutes.productDetailPath(product.id));
```

---

## 💉 INYECCIÓN DE DEPENDENCIAS

### Setup con GetIt

```dart
// lib/app/di.dart
final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // === CORE ===
  
  // Network
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<Connectivity>(() => Connectivity());
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(getIt<Connectivity>()),
  );

  // Database
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // === FEATURES ===
  
  // Catalog
  getIt.registerLazySingleton<CatalogRemoteDataSource>(
    () => CatalogRemoteDataSourceImpl(getIt<DioClient>()),
  );
  
  getIt.registerLazySingleton<CatalogLocalDataSource>(
    () => CatalogLocalDataSourceImpl(getIt<AppDatabase>()),
  );
  
  getIt.registerLazySingleton<CatalogRepository>(
    () => CatalogRepositoryImpl(
      remoteDataSource: getIt<CatalogRemoteDataSource>(),
      localDataSource: getIt<CatalogLocalDataSource>(),
      networkInfo: getIt<NetworkInfo>(),
    ),
  );
}
```

### Tipos de Registro

```dart
// 1. Singleton (siempre la misma instancia)
getIt.registerSingleton<DioClient>(DioClient());

// 2. LazySingleton (se crea cuando se usa por primera vez)
getIt.registerLazySingleton<DioClient>(() => DioClient());

// 3. Factory (nueva instancia cada vez)
getIt.registerFactory<CatalogRepository>(
  () => CatalogRepositoryImpl(...),
);
```

### Uso

```dart
// Obtener instancia
final client = getIt<DioClient>();

// En Riverpod
final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepositoryImpl(
    remoteDataSource: getIt<CatalogRemoteDataSource>(),
    localDataSource: getIt<CatalogLocalDataSource>(),
    networkInfo: getIt<NetworkInfo>(),
  );
});
```

---

## ❌ MANEJO DE ERRORES

### Jerarquía de Errores

```
Exception (Capa de Datos)
    │
    ▼
Mapper
    │
    ▼
Failure (Capa de Dominio)
    │
    ▼
UI (Mensaje al usuario)
```

### 1. Exceptions (Data Layer)

```dart
// lib/core/error/exceptions.dart
abstract class AppException implements Exception {
  final String message;
  final String? code;
  
  AppException(this.message, [this.code]);
}

class ServerException extends AppException {
  ServerException([String message = 'Error del servidor']) 
    : super(message);
}

class NetworkException extends AppException {
  NetworkException([String message = 'No hay conexión']) 
    : super(message);
}

class CacheException extends AppException {
  CacheException([String message = 'Error de caché']) 
    : super(message);
}
```

**Uso:**
```dart
// En DataSource
if (response.statusCode != 200) {
  throw ServerException('Failed to fetch products');
}
```

### 2. Failures (Domain Layer)

```dart
// lib/core/error/failures.dart
@freezed
class Failure with _$Failure {
  const factory Failure.server({
    @Default('Error del servidor') String message,
  }) = ServerFailure;

  const factory Failure.network({
    @Default('No hay conexión a internet') String message,
  }) = NetworkFailure;

  const factory Failure.cache({
    @Default('Error de caché') String message,
  }) = CacheFailure;

  const factory Failure.timeout({
    @Default('La solicitud tardó demasiado') String message,
  }) = TimeoutFailure;

  const factory Failure.unknown({
    @Default('Ocurrió un error inesperado') String message,
  }) = UnknownFailure;
}
```

### 3. Error Mapper

```dart
// lib/core/error/error_mapper.dart
class ErrorMapper {
  static Failure mapExceptionToFailure(Exception exception) {
    if (exception is ServerException) {
      return Failure.server(message: exception.message);
    } else if (exception is NetworkException) {
      return Failure.network(message: exception.message);
    } else if (exception is CacheException) {
      return Failure.cache(message: exception.message);
    } else if (exception is DioException) {
      return _mapDioException(exception);
    } else {
      return Failure.unknown(message: exception.toString());
    }
  }

  static Failure _mapDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const Failure.timeout();
      case DioExceptionType.connectionError:
        return const Failure.network();
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        if (statusCode != null && statusCode >= 500) {
          return const Failure.server();
        }
        return const Failure.unknown();
      default:
        return const Failure.unknown();
    }
  }
}
```

### 4. Uso en Repository

```dart
try {
  final products = await remoteDataSource.getProducts(...);
  return Right(ProductMapper.toEntityList(products));
} on ServerException catch (e) {
  return Left(ErrorMapper.mapExceptionToFailure(e));
} catch (e) {
  return Left(Failure.unknown(message: e.toString()));
}
```

### 5. Mostrar en UI

```dart
state.when(
  error: (failure) {
    return AppErrorView(
      message: failure.message, // Mensaje user-friendly
      onRetry: () {
        ref.read(catalogProvider.notifier).loadProducts(refresh: true);
      },
    );
  },
  // ...
);
```

---

## 🎨 WIDGETS PERSONALIZADOS

### AppLoader

```dart
// lib/core/widgets/app_loader.dart
class AppLoader extends StatelessWidget {
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          if (message != null) ...[
            SizedBox(height: 16),
            Text(message!),
          ],
        ],
      ),
    );
  }
}
```

### Shimmer Effect

```dart
// lib/core/widgets/shimmer/product_card_shimmer.dart
class ProductCardShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Column(
          children: [
            Container(height: 150, color: Colors.white), // Imagen
            SizedBox(height: 8),
            Container(height: 14, color: Colors.white), // Título
            SizedBox(height: 4),
            Container(height: 12, color: Colors.white), // Precio
          ],
        ),
      ),
    );
  }
}
```

---

## 🔧 UTILIDADES

### Extensions

```dart
// lib/core/utils/extensions.dart

// String
extension StringExtensions on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

// double
extension DoubleExtensions on double {
  String toCurrency({String symbol = '\$'}) {
    return NumberFormat.currency(symbol: symbol, decimalDigits: 2).format(this);
  }
}

// BuildContext
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
```

### Debouncer

```dart
// lib/core/utils/debounce.dart
class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer({required this.delay});

  void call(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}

// Uso en búsqueda
class _SearchBarState extends State<SearchBar> {
  late final Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    _debouncer = Debouncer(delay: Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value) {
        _debouncer(() {
          widget.onSearch(value); // Solo se ejecuta después de 500ms
        });
      },
    );
  }
}
```

---

## 📊 RESUMEN FINAL

### Flujo Completo en 10 Pasos

1. **Usuario abre app** → `main.dart`
2. **Setup DI** → GetIt registra dependencias
3. **Router navega** → GoRouter carga CatalogPage
4. **initState** → Llama a `loadProducts()`
5. **StateNotifier** → Cambia estado a `loading`
6. **UseCase** → Ejecuta lógica de negocio
7. **Repository** → Verifica internet, llama DataSource
8. **DataSource** → Hace request a API
9. **Mapper** → Convierte Model → Entity
10. **UI se reconstruye** → Muestra productos

### Ventajas de Esta Arquitectura

✅ **Testeable**: Cada capa se puede testear independientemente
✅ **Escalable**: Fácil agregar features
✅ **Mantenible**: Cambios localizados
✅ **Flexible**: Puedes cambiar API, DB, UI sin afectar otras capas
✅ **Type-safe**: Detección de errores en compilación
✅ **Offline-first**: Funciona sin internet

### Librerías Clave

| Librería | Propósito | ¿Por qué? |
|----------|-----------|-----------|
| **Riverpod** | Estado | Type-safe, testeable |
| **Freezed** | Inmutabilidad | Menos boilerplate |
| **Dartz** | Programación funcional | Manejo de errores elegante |
| **GoRouter** | Navegación | Declarativo, deep linking |
| **Dio** | Networking | Interceptores, potente |
| **SQLite** | Persistencia | Relacional, maduro |
| **GetIt** | DI | Simple, efectivo |

---

## 🎓 CONCLUSIÓN

Has construido una aplicación profesional que:

1. **Sigue Clean Architecture** - Código desacoplado y testeable
2. **Usa las mejores librerías** - Cada una elegida por razones técnicas
3. **Maneja errores correctamente** - Excepciones → Failures → UI
4. **Funciona offline** - Caché con SQLite
5. **Es reactiva** - Riverpod gestiona el estado
6. **Es escalable** - Fácil agregar features

**Esta arquitectura es usada en apps de producción con millones de usuarios.** 🚀

