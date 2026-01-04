# Expense Tracker - Guía de Instalación y Configuración

## 📋 Requisitos Previos

### 1. Instalar Flutter

#### Windows:
1. Descarga el SDK de Flutter desde: https://docs.flutter.dev/get-started/install/windows
2. Extrae el archivo ZIP en una ubicación (ej: `C:\src\flutter`)
3. Agrega Flutter al PATH del sistema:
   - Busca "Variables de entorno" en Windows
   - Edita la variable PATH
   - Agrega: `C:\src\flutter\bin`
4. Verifica la instalación:
   ```bash
   flutter doctor
   ```

#### macOS:
```bash
# Usando Homebrew
brew install flutter

# Verificar instalación
flutter doctor
```

#### Linux:
```bash
# Descarga Flutter
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.16.0-stable.tar.xz

# Extrae el archivo
tar xf flutter_linux_3.16.0-stable.tar.xz

# Agrega al PATH (en ~/.bashrc o ~/.zshrc)
export PATH="$PATH:`pwd`/flutter/bin"

# Verificar instalación
flutter doctor
```

### 2. Instalar Android Studio

1. Descarga Android Studio desde: https://developer.android.com/studio
2. Instala Android Studio
3. Abre Android Studio → Settings → Plugins
4. Instala los plugins:
   - Flutter
   - Dart
5. Configura Android SDK:
   - Settings → Appearance & Behavior → System Settings → Android SDK
   - Instala Android SDK (API 33 o superior)
   - Instala Android SDK Command-line Tools

### 3. Configurar un Dispositivo

#### Opción A: Dispositivo Físico Android
1. Habilita "Opciones de desarrollo" en tu dispositivo Android:
   - Configuración → Acerca del teléfono
   - Toca 7 veces en "Número de compilación"
2. Habilita "Depuración USB" en Opciones de desarrollo
3. Conecta el dispositivo via USB
4. Verifica:
   ```bash
   flutter devices
   ```

#### Opción B: Emulador Android
1. Abre Android Studio → Device Manager
2. Crea un nuevo dispositivo virtual (AVD)
3. Selecciona un dispositivo (ej: Pixel 5)
4. Selecciona una imagen del sistema (ej: API 33)
5. Inicia el emulador
6. Verifica:
   ```bash
   flutter devices
   ```

## 🔥 Configuración de Firebase

### 1. Crear Proyecto Firebase

1. Ve a: https://console.firebase.google.com/
2. Click en "Agregar proyecto"
3. Nombre del proyecto: `expense-tracker-app` (o el que prefieras)
4. Desactiva Google Analytics (opcional)
5. Click en "Crear proyecto"

### 2. Configurar Firebase para Android

1. En la consola de Firebase, click en el ícono de Android
2. Registra tu app:
   - **Nombre del paquete Android**: `com.expensetracker.app`
   - **Apodo de la app**: Expense Tracker
   - Click en "Registrar app"

3. Descarga el archivo `google-services.json`
4. Coloca `google-services.json` en:
   ```
   android/app/google-services.json
   ```

### 3. Habilitar Servicios Firebase

En la consola de Firebase:

#### Authentication:
1. Click en "Authentication" → "Get Started"
2. Click en "Sign-in method"
3. Habilita "Email/Password"
4. Click en "Save"

#### Firestore Database:
1. Click en "Firestore Database" → "Create database"
2. Selecciona "Start in test mode"
3. Selecciona una ubicación (ej: us-central)
4. Click en "Enable"

#### Reglas de seguridad Firestore (temporal para desarrollo):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**IMPORTANTE**: Estas reglas son solo para desarrollo. Para producción, implementa reglas más restrictivas.

### 4. Configurar Firebase Hosting (Opcional - para versión web)

```bash
# Instalar Firebase CLI
npm install -g firebase-tools

# Login a Firebase
firebase login

# Inicializar Firebase en el proyecto
firebase init hosting

# Selecciona el proyecto que creaste
# Public directory: build/web
# Configure as single-page app: Yes
# Set up automatic builds and deploys: No
```

## 🚀 Instalación del Proyecto

### 1. Clonar/Abrir el Proyecto

```bash
cd /ruta/a/hola-mundo
```

### 2. Instalar Dependencias

```bash
flutter pub get
```

### 3. Generar Archivos de Localización

```bash
flutter gen-l10n
```

### 4. Verificar Configuración

```bash
flutter doctor -v
```

Asegúrate de que no haya errores críticos (✗). Las advertencias (!) son opcionales.

## ▶️ Ejecutar la Aplicación

### Modo Debug (Desarrollo)

```bash
# Ver dispositivos disponibles
flutter devices

# Ejecutar en el primer dispositivo disponible
flutter run

# Ejecutar en un dispositivo específico
flutter run -d <device-id>

# Ejecutar con hot reload
flutter run --hot
```

### Modo Release (Producción)

```bash
# Android APK
flutter build apk --release

# El APK estará en: build/app/outputs/flutter-apk/app-release.apk

# Android App Bundle (para Google Play)
flutter build appbundle --release
```

### Ejecutar en Web

```bash
# Modo desarrollo
flutter run -d chrome

# Build para producción
flutter build web

# Deploy a Firebase Hosting
firebase deploy --only hosting
```

## 🛠️ Estructura del Proyecto

```
lib/
├── core/
│   ├── constants/      # Constantes de la app
│   └── theme/          # Temas Material Design
├── models/             # Modelos de datos
├── providers/          # State management (Provider)
├── screens/            # Pantallas de la app
│   ├── auth/          # Login, Register
│   ├── dashboard/     # Dashboard principal
│   ├── transactions/  # Gastos e ingresos
│   ├── budgets/       # Presupuestos
│   └── settings/      # Configuración
├── services/           # Servicios (Firebase)
├── l10n/              # Archivos de traducción
└── main.dart          # Punto de entrada
```

## 🔍 Solución de Problemas Comunes

### Error: "google-services.json not found"
**Solución**: Asegúrate de colocar el archivo `google-services.json` en `android/app/`

### Error: "Multidex error"
**Solución**: Ya está configurado en `build.gradle` con `multiDexEnabled true`

### Error: "Firebase not initialized"
**Solución**: Verifica que Firebase esté inicializado en `main.dart` antes de `runApp()`

### Hot reload no funciona
**Solución**: Usa `flutter run --hot` o presiona `r` en la terminal después de hacer cambios

### Errores de compilación
```bash
# Limpia el proyecto
flutter clean

# Reinstala dependencias
flutter pub get

# Vuelve a ejecutar
flutter run
```

## 📱 Características Implementadas

✅ Autenticación con Firebase (Email/Password)
✅ Dashboard con analítica visual
✅ Agregar/editar gastos e ingresos
✅ Categorías personalizables
✅ Modo oscuro/claro
✅ Internacionalización (Español/Inglés)
✅ Selección de múltiples monedas (incluye Peso Uruguayo)
✅ Gráficos con fl_chart

## 🎯 Funcionalidades Por Implementar

Las siguientes funcionalidades están en la estructura pero requieren implementación completa:

- [ ] Presupuestos mensuales por categoría
- [ ] Gastos recurrentes con recordatorios
- [ ] Exportación a CSV/PDF
- [ ] Filtros avanzados de transacciones
- [ ] Búsqueda de transacciones
- [ ] Gráficos de tendencias temporales
- [ ] Notificaciones push

## 🔐 Seguridad

**IMPORTANTE - Antes de ir a producción:**

1. Actualiza las reglas de Firestore:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }

    // Transactions collection
    match /transactions/{transactionId} {
      allow read, write: if request.auth != null &&
        resource.data.userId == request.auth.uid;
    }

    // Categories collection
    match /categories/{categoryId} {
      allow read, write: if request.auth != null &&
        resource.data.userId == request.auth.uid;
    }

    // Budgets collection
    match /budgets/{budgetId} {
      allow read, write: if request.auth != null &&
        resource.data.userId == request.auth.uid;
    }

    // Recurring transactions
    match /recurring/{recurringId} {
      allow read, write: if request.auth != null &&
        resource.data.userId == request.auth.uid;
    }
  }
}
```

2. Configura autenticación de dos factores
3. Implementa rate limiting
4. Revisa y actualiza dependencias regularmente

## 📧 Soporte

Si tienes problemas con la instalación o configuración, verifica:

1. Versión de Flutter: `flutter --version`
2. Estado del doctor: `flutter doctor -v`
3. Logs detallados: `flutter run -v`
4. Consola de Firebase para errores del backend

## 🎨 Personalización

### Cambiar Colores del Tema

Edita `lib/core/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF6750A4); // Tu color
```

### Agregar Nuevas Categorías por Defecto

Edita `lib/models/category_model.dart` en el método `defaultCategories()`

### Cambiar Moneda por Defecto

Edita `lib/models/user_profile_model.dart`:
```dart
this.currencyCode = 'USD', // Cambia a tu moneda
```

---

¡Listo! Tu aplicación de Expense Tracker está configurada y lista para usar. 🎉
