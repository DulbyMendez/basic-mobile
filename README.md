# Basic Mobile

Aplicación Flutter escalable construida con Clean Architecture, patrón BLoC y orientada a features.

## 📋 Tabla de Contenidos

- [Arquitectura](#arquitectura)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Clean Architecture - Separación de Capas](#clean-architecture---separación-de-capas)
- [Escalabilidad con Features](#escalabilidad-con-features)
- [Configuración de Colores](#configuración-de-colores)
- [Componentes Genéricos](#componentes-genéricos)
- [Dependency Injection](#dependency-injection)
- [Navegación](#navegación)
- [Manejo de Errores](#manejo-de-errores)
- [API Client](#api-client)

---

## 🏗️ Arquitectura

Este proyecto sigue los principios de **Clean Architecture** combinados con el patrón **BLoC** para la gestión de estado, garantizando:

- ✅ **Separación de responsabilidades**: Cada capa tiene una responsabilidad única
- ✅ **Independencia de frameworks**: La lógica de negocio no depende de Flutter
- ✅ **Testabilidad**: Cada capa puede ser testeada independientemente
- ✅ **Escalabilidad**: Fácil agregar nuevas features sin afectar las existentes
- ✅ **Mantenibilidad**: Código organizado y fácil de entender

### Principios Clave

1. **Dependencias apuntan hacia adentro**: Las capas externas dependen de las internas, nunca al revés
2. **Domain es independiente**: No depende de ninguna otra capa
3. **Data implementa Domain**: Los repositorios de data implementan las interfaces de domain
4. **Presentation depende de Domain**: Las vistas usan casos de uso y entidades

---

## 📁 Estructura del Proyecto

```
lib/
├── core/                          # Código compartido entre features
│   ├── config/                   # Configuración de la app
│   │   └── app_config.dart       # Bundle ID, nombre, versión
│   ├── di/                       # Dependency Injection
│   │   └── injection_container.dart
│   ├── error/                    # Manejo centralizado de errores
│   │   ├── error_handler.dart
│   │   └── failures.dart
│   ├── navigation/               # Configuración de rutas
│   │   ├── app_router.dart
│   │   └── route_guards.dart
│   ├── network/                  # Cliente API y configuración
│   │   ├── api_client.dart
│   │   └── api_config.dart
│   ├── storage/                  # Servicios de almacenamiento
│   │   ├── secure_storage_service.dart
│   │   └── local_storage_service.dart
│   ├── styles/                   # Tema y colores
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   ├── utils/                    # Utilidades generales
│   └── widgets/                  # Componentes reutilizables
│       ├── app_button.dart
│       └── main_navigation.dart
│
└── features/                     # Módulos de funcionalidad
    ├── auth/                     # Feature de autenticación
    │   ├── data/                 # Capa de datos
    │   │   ├── datasources/      # Fuentes de datos (local/remote)
    │   │   ├── models/           # Modelos de datos
    │   │   └── repositories/     # Implementación de repositorios
    │   ├── domain/               # Capa de dominio (lógica de negocio)
    │   │   ├── entities/         # Entidades de negocio
    │   │   ├── repositories/     # Interfaces de repositorios
    │   │   └── usecases/         # Casos de uso
    │   └── presentation/         # Capa de presentación
    │       ├── bloc/             # BLoC (estado, eventos)
    │       ├── screens/          # Pantallas
    │       └── widgets/          # Widgets específicos de la feature
    ├── home/
    ├── menu1/
    ├── menu2/
    ├── menu3/
    └── profile/
```

---

## 🎯 Clean Architecture - Separación de Capas

### 1. Domain Layer (Lógica de Negocio)

**Ubicación**: `features/[feature]/domain/`

**Responsabilidades**:
- Define las reglas de negocio
- Contiene entidades puras (sin dependencias de frameworks)
- Define interfaces de repositorios
- Implementa casos de uso

**Ejemplo**:
```dart
// domain/entities/user.dart
class User extends Equatable {
  final String id;
  final String email;
  // Sin dependencias de Flutter o frameworks externos
}

// domain/repositories/auth_repository.dart
abstract class AuthRepository {
  Future<Either<Failure, User>> login(AuthCredentials credentials);
}

// domain/usecases/login_usecase.dart
class LoginUseCase {
  final AuthRepository repository;
  
  Future<Either<Failure, User>> call(AuthCredentials credentials) {
    // Lógica de validación y negocio
  }
}
```

**Reglas**:
- ❌ NO puede importar nada de `data` o `presentation`
- ❌ NO puede usar widgets de Flutter
- ✅ Solo contiene lógica pura de Dart

### 2. Data Layer (Fuentes de Datos)

**Ubicación**: `features/[feature]/data/`

**Responsabilidades**:
- Implementa las interfaces de `domain`
- Maneja la comunicación con APIs y almacenamiento local
- Convierte modelos a entidades y viceversa

**Ejemplo**:
```dart
// data/models/user_model.dart
class UserModel extends User {
  // Extiende la entidad y agrega métodos de serialización
  factory UserModel.fromJson(Map<String, dynamic> json) { ... }
  Map<String, dynamic> toJson() { ... }
}

// data/datasources/auth_remote_data_source.dart
abstract class AuthRemoteDataSource {
  Future<UserModel> login(AuthCredentialsModel credentials);
}

// data/repositories/auth_repository_impl.dart
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;
  final AuthRemoteDataSource remoteDataSource;
  
  // Implementa la interfaz de domain
  @override
  Future<Either<Failure, User>> login(AuthCredentials credentials) {
    // Lógica de implementación
  }
}
```

**Reglas**:
- ✅ Implementa interfaces de `domain`
- ✅ Puede usar servicios de `core` (storage, network)
- ❌ NO puede importar nada de `presentation`

### 3. Presentation Layer (UI)

**Ubicación**: `features/[feature]/presentation/`

**Responsabilidades**:
- Maneja la interfaz de usuario
- Gestiona el estado con BLoC
- Muestra datos y maneja interacciones del usuario

**Ejemplo**:
```dart
// presentation/bloc/auth_bloc.dart
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase; // Usa casos de uso de domain
  
  Future<void> _onLoginRequested(LoginRequested event, Emitter emit) async {
    final result = await loginUseCase(event.credentials);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }
}

// presentation/screens/login_screen.dart
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(loginUseCase: sl()),
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          // UI basada en el estado
        },
      ),
    );
  }
}
```

**Reglas**:
- ✅ Puede usar widgets de Flutter
- ✅ Depende de `domain` (usa casos de uso y entidades)
- ❌ NO puede importar directamente de `data`

---

## 🚀 Escalabilidad con Features

### Agregar una Nueva Feature

Para agregar una nueva feature, sigue estos pasos:

#### 1. Crear la Estructura de Carpetas

```bash
lib/features/nueva_feature/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── bloc/
    ├── screens/
    └── widgets/
```

#### 2. Implementar Domain (Empezar desde aquí)

```dart
// domain/entities/product.dart
class Product extends Equatable {
  final String id;
  final String name;
  final double price;
  
  const Product({required this.id, required this.name, required this.price});
  
  @override
  List<Object?> get props => [id, name, price];
}

// domain/repositories/product_repository.dart
abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProductById(String id);
}

// domain/usecases/get_products_usecase.dart
class GetProductsUseCase {
  final ProductRepository repository;
  
  GetProductsUseCase(this.repository);
  
  Future<Either<Failure, List<Product>>> call() {
    return repository.getProducts();
  }
}
```

#### 3. Implementar Data

```dart
// data/models/product_model.dart
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.price,
  });
  
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      price: json['price'].toDouble(),
    );
  }
}

// data/datasources/product_remote_data_source.dart
abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final ApiClient apiClient;
  
  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await apiClient.get('/products');
    final List<dynamic> productsJson = response['data'];
    return productsJson.map((json) => ProductModel.fromJson(json)).toList();
  }
}

// data/repositories/product_repository_impl.dart
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  
  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      final products = await remoteDataSource.getProducts();
      return Right(products);
    } catch (e) {
      return Left(ErrorHandler.mapExceptionToFailure(e));
    }
  }
}
```

#### 4. Implementar Presentation

```dart
// presentation/bloc/product_event.dart
abstract class ProductEvent extends Equatable {}
class LoadProducts extends ProductEvent {}

// presentation/bloc/product_state.dart
abstract class ProductState extends Equatable {}
class ProductLoading extends ProductState {}
class ProductLoaded extends ProductState {
  final List<Product> products;
  ProductLoaded(this.products);
}

// presentation/bloc/product_bloc.dart
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProductsUseCase;
  
  ProductBloc({required this.getProductsUseCase}) : super(ProductLoading()) {
    on<LoadProducts>(_onLoadProducts);
  }
  
  Future<void> _onLoadProducts(LoadProducts event, Emitter emit) async {
    emit(ProductLoading());
    final result = await getProductsUseCase();
    result.fold(
      (failure) => emit(ProductError(failure.message)),
      (products) => emit(ProductLoaded(products)),
    );
  }
}

// presentation/screens/products_screen.dart
class ProductsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductBloc(getProductsUseCase: sl())..add(LoadProducts()),
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoaded) {
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(state.products[index].name));
              },
            );
          }
          return CircularProgressIndicator();
        },
      ),
    );
  }
}
```

#### 5. Registrar en Dependency Injection

```dart
// core/di/injection_container.dart
// Agregar al final de init()

// Nueva feature - Data sources
sl.registerLazySingleton<ProductRemoteDataSource>(
  () => ProductRemoteDataSourceImpl(apiClient: sl()),
);

// Nueva feature - Repository
sl.registerLazySingleton<ProductRepository>(
  () => ProductRepositoryImpl(remoteDataSource: sl()),
);

// Nueva feature - Use cases
sl.registerLazySingleton(() => GetProductsUseCase(sl()));
```

#### 6. Agregar Ruta (si es necesario)

```dart
// core/navigation/app_router.dart
class AppRouter {
  // ... rutas existentes
  static const String products = '/products';
}

// Agregar en routes:
GoRoute(
  path: AppRouter.products,
  builder: (context, state) => const ProductsScreen(),
),
```

### Ventajas de esta Estructura

- ✅ **Aislamiento**: Cada feature es independiente
- ✅ **Reutilización**: El código de `core` se comparte
- ✅ **Mantenibilidad**: Cambios en una feature no afectan otras
- ✅ **Testabilidad**: Cada capa se testea por separado
- ✅ **Colaboración**: Diferentes desarrolladores pueden trabajar en features diferentes

---

## 🎨 Configuración de Colores

### Uso de AppColors

**NUNCA** uses `Colors.blue`, `Colors.red`, etc. directamente. **SIEMPRE** usa `AppColors`:

```dart
// ❌ INCORRECTO
Container(
  color: Colors.blue,
  child: Text('Texto', style: TextStyle(color: Colors.white)),
)

// ✅ CORRECTO
import 'package:basic_mobile/core/styles/app_colors.dart';

Container(
  color: AppColors.primary,
  child: Text('Texto', style: TextStyle(color: AppColors.white)),
)
```

### Colores Disponibles

```dart
// Colores primarios
AppColors.primary          // Color principal de la app
AppColors.primaryDark      // Variante oscura
AppColors.primaryLight     // Variante clara

// Colores secundarios
AppColors.secondary
AppColors.secondaryDark
AppColors.secondaryLight

// Fondos
AppColors.background       // Fondo principal
AppColors.surface         // Superficie (cards, etc.)
AppColors.surfaceDark     // Superficie modo oscuro

// Textos
AppColors.textPrimary     // Texto principal
AppColors.textSecondary    // Texto secundario
AppColors.textHint        // Texto de ayuda/hint

// Estados
AppColors.success         // Éxito
AppColors.error           // Error
AppColors.warning         // Advertencia
AppColors.info            // Información

// Básicos
AppColors.white
AppColors.black

// Bordes y divisores
AppColors.border
AppColors.divider
```

### Personalizar Colores

Edita `lib/core/styles/app_colors.dart`:

```dart
class AppColors {
  // Cambia estos valores según tu marca
  static const Color primary = Color(0xFF1028C9); // Tu color principal
  static const Color secondary = Color(0xFF03DAC6);
  // ...
}
```

**Importante**: Después de cambiar colores, ejecuta `flutter clean` y reconstruye.

---

## 🧩 Componentes Genéricos

Los componentes reutilizables se encuentran en `lib/core/widgets/`. Estos widgets pueden ser usados en cualquier parte de la aplicación.

### Crear un Componente Genérico

#### Ejemplo: AppButton

```dart
// lib/core/widgets/app_button.dart
import 'package:flutter/material.dart';
import 'package:basic_mobile/core/styles/app_colors.dart';

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isPrimary;
  final Color? backgroundColor;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isPrimary = true,
    this.backgroundColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? 
          (isPrimary ? AppColors.primary : AppColors.secondary),
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon),
            const SizedBox(width: 8),
          ],
          Text(label),
        ],
      ),
    );
  }
}
```

### Usar el Componente

```dart
// En cualquier pantalla
import 'package:basic_mobile/core/widgets/app_button.dart';

AppButton(
  label: 'Iniciar Sesión',
  onPressed: () {
    // Lógica
  },
  icon: Icons.login,
)

// Con color personalizado
AppButton(
  label: 'Eliminar',
  backgroundColor: AppColors.error,
  onPressed: () {
    // Lógica
  },
)
```

### Reglas para Componentes Genéricos

1. ✅ **Ubicación**: `lib/core/widgets/`
2. ✅ **Usa AppColors**: Nunca uses `Colors.` directamente
3. ✅ **Reutilizable**: Debe poder usarse en múltiples contextos
4. ✅ **Configurable**: Acepta parámetros para personalización
5. ✅ **Documentado**: Incluye comentarios sobre su uso
6. ❌ **Sin lógica de negocio**: Solo UI, sin casos de uso o repositorios

### Ejemplos de Componentes Genéricos

- `AppButton`: Botón estilizado reutilizable
- `AppTextField`: Campo de texto con validación
- `AppCard`: Card con estilo consistente
- `AppDialog`: Diálogo modal estilizado
- `LoadingIndicator`: Indicador de carga
- `ErrorWidget`: Widget para mostrar errores

---

## 💉 Dependency Injection

El proyecto usa **get_it** para Dependency Injection. Todas las dependencias se registran en `lib/core/di/injection_container.dart`.

### Obtener una Dependencia

```dart
import 'package:basic_mobile/core/di/injection_container.dart';

// Obtener instancia
final apiClient = sl<ApiClient>();
final authRepository = sl<AuthRepository>();
final loginUseCase = sl<LoginUseCase>();
```

### Registrar una Nueva Dependencia

```dart
// En injection_container.dart
Future<void> init() async {
  // ... registros existentes
  
  // Nueva dependencia
  sl.registerLazySingleton<MiServicio>(
    () => MiServicioImpl(dependencia: sl()),
  );
}
```

### Tipos de Registro

- `registerLazySingleton`: Se crea la primera vez que se solicita, luego se reutiliza
- `registerSingleton`: Se crea inmediatamente
- `registerFactory`: Se crea una nueva instancia cada vez

---

## 🧭 Navegación

El proyecto usa **go_router** para navegación declarativa.

### Rutas Definidas

```dart
// core/navigation/app_router.dart
class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String menu1 = '/menu1';
  static const String menu2 = '/menu2';
  static const String menu3 = '/menu3';
  static const String profile = '/profile';
}
```

### Navegar

```dart
import 'package:go_router/go_router.dart';
import 'package:basic_mobile/core/navigation/app_router.dart';

// Navegar a una ruta
context.go(AppRouter.home);

// Navegar y reemplazar (sin poder volver)
context.pushReplacement(AppRouter.login);

// Navegar y poder volver
context.push(AppRouter.profile);
```

### Rutas Protegidas

Las rutas protegidas requieren autenticación. El `route_guards.dart` verifica automáticamente si el usuario está autenticado antes de permitir el acceso.

---

## ⚠️ Manejo de Errores

### ErrorHandler

El `ErrorHandler` centraliza el manejo de errores:

```dart
import 'package:basic_mobile/core/error/error_handler.dart';
import 'package:basic_mobile/core/error/failures.dart';

try {
  // Código que puede fallar
} catch (e) {
  final failure = ErrorHandler.mapExceptionToFailure(e);
  // failure.message contiene el mensaje en español
}
```

### Tipos de Failures

- `ServerFailure`: Errores del servidor (500, etc.)
- `NetworkFailure`: Problemas de conexión
- `AuthFailure`: Errores de autenticación (401, 403)
- `ValidationFailure`: Errores de validación
- `CacheFailure`: Errores de almacenamiento local
- `UnknownFailure`: Errores no categorizados

### Uso en BLoC

```dart
final result = await useCase.call();
result.fold(
  (failure) => emit(ErrorState(ErrorHandler.getErrorMessage(failure))),
  (data) => emit(SuccessState(data)),
);
```

---

## 🌐 API Client

El `ApiClient` maneja todas las peticiones HTTP con interceptores automáticos.

### Uso Básico

```dart
import 'package:basic_mobile/core/di/injection_container.dart';

final apiClient = sl<ApiClient>();

// GET
final response = await apiClient.get('/users', queryParameters: {'page': 1});

// POST
final response = await apiClient.post('/users', data: {'name': 'Juan'});

// PUT
final response = await apiClient.put('/users/1', data: {'name': 'Juan Updated'});

// DELETE
final response = await apiClient.delete('/users/1');
```

### Formato de Respuesta

Todas las respuestas siguen este formato:

```dart
{
  'status': 'success' | 'error',
  'message': 'Mensaje descriptivo',
  'data': {...} // Datos de la respuesta
}
```

### Manejo Automático de Tokens

- ✅ Agrega automáticamente el token Bearer en cada request
- ✅ Detecta tokens expirados (401) y limpia la sesión
- ✅ Puede ejecutar un callback personalizado cuando el token expira

### Configurar Base URL

Edita `lib/core/network/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'https://tu-api.com/api';
}
```

---

## 📝 Convenciones de Código

### Nombres de Archivos

- **Entities**: `user.dart`, `product.dart` (singular, minúsculas)
- **Models**: `user_model.dart`, `product_model.dart` (singular + `_model`)
- **Repositories**: `auth_repository.dart` (feature + `_repository`)
- **Use Cases**: `login_usecase.dart` (acción + `_usecase`)
- **BLoC**: `auth_bloc.dart`, `auth_event.dart`, `auth_state.dart`
- **Screens**: `login_screen.dart` (feature + `_screen`)
- **Widgets**: `app_button.dart` (prefijo `app_` para genéricos)

### Imports

**SIEMPRE** usa imports absolutos con `package:basic_mobile/...`:

```dart
// ✅ CORRECTO
import 'package:basic_mobile/core/styles/app_colors.dart';
import 'package:basic_mobile/features/auth/domain/entities/user.dart';

// ❌ INCORRECTO
import '../../core/styles/app_colors.dart';
import '../../../auth/domain/entities/user.dart';
```

### Strings y Mensajes

- ✅ **Strings visibles al usuario**: En español
- ✅ **Código**: En inglés (variables, funciones, clases)
- ✅ **Comentarios**: En español

---

## 🚀 Comandos Útiles

```bash
# Limpiar proyecto
flutter clean

# Obtener dependencias
flutter pub get

# Analizar código
flutter analyze

# Ejecutar tests
flutter test

# Cambiar bundle identifier
./scripts/update_bundle_id.sh com.tu.empresa.tuapp
```

---

## 📚 Recursos Adicionales

- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Flutter Best Practices](https://docs.flutter.dev/development/data-and-backend/state-mgmt/options#bloc--rx)

---

## 🤝 Contribuir

Al agregar nuevas features o componentes:

1. Sigue la estructura de carpetas establecida
2. Usa `AppColors` para todos los colores
3. Implementa las tres capas (domain, data, presentation)
4. Registra dependencias en `injection_container.dart`
5. Documenta componentes genéricos con comentarios claros

---

## 📄 Licencia

Este proyecto es privado y confidencial.
