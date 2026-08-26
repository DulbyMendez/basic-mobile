# Cambiar Bundle Identifier

## Método Rápido (Recomendado) ⚡

Usa el script helper para actualizar el bundle identifier en todos los lugares automáticamente:

```bash
./scripts/update_bundle_id.sh com.tu.empresa.tuapp
```

Este script actualiza automáticamente:
- ✅ Android: `namespace` y `applicationId` en `android/app/build.gradle.kts`
- ✅ iOS: `PRODUCT_BUNDLE_IDENTIFIER` en `ios/Runner.xcodeproj/project.pbxproj`
- ✅ Config: `bundleId` en `lib/core/config/app_config.dart`

**Ejemplo:**
```bash
./scripts/update_bundle_id.sh com.miempresa.miapp
```

## Método Manual

Si prefieres hacerlo manualmente, actualiza estos archivos:

### 1. Android (`android/app/build.gradle.kts`)
```kotlin
android {
    namespace = "com.tu.empresa.tuapp"  // Cambiar aquí
    
    defaultConfig {
        applicationId = "com.tu.empresa.tuapp"  // Cambiar aquí
    }
}
```

### 2. iOS (`ios/Runner.xcodeproj/project.pbxproj`)
Busca y reemplaza todas las ocurrencias de:
```
PRODUCT_BUNDLE_IDENTIFIER = com.example.basicMobile;
```
Por:
```
PRODUCT_BUNDLE_IDENTIFIER = com.tu.empresa.tuapp;
```

### 3. Config (`lib/core/config/app_config.dart`)
```dart
static const String bundleId = 'com.tu.empresa.tuapp';  // Cambiar aquí
```

## Después de Cambiar

1. Limpia el proyecto:
   ```bash
   flutter clean
   ```

2. Reinstala dependencias:
   ```bash
   flutter pub get
   ```

3. Reconstruye el proyecto

## Formato del Bundle ID

El bundle identifier debe seguir el formato inverso de dominio:
- ✅ Correcto: `com.empresa.app`, `io.github.usuario.app`
- ❌ Incorrecto: `mi app`, `app-123`, `com.empresa`

