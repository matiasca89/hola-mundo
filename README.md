# 💰 Expense Tracker App

Una aplicación moderna de seguimiento de gastos desarrollada con Flutter y Firebase.

## 📱 Características

- ✅ **Autenticación segura** con Firebase Authentication
- ✅ **Dashboard analítico** con gráficos visuales
- ✅ **Gestión de gastos e ingresos**
- ✅ **Categorías personalizables** con iconos y colores
- ✅ **Modo oscuro/claro** con Material Design 3
- ✅ **Multiidioma** (Español/Inglés)
- ✅ **Múltiples monedas** incluyendo Peso Uruguayo (UYU)
- ✅ **Sincronización en tiempo real** con Firestore
- ✅ **Diseño minimalista y moderno**

## 🚧 Funcionalidades en Desarrollo

- ⏳ Presupuestos mensuales por categoría
- ⏳ Gastos recurrentes con recordatorios
- ⏳ Exportación a CSV/PDF
- ⏳ Filtros y búsqueda avanzada
- ⏳ Notificaciones push

## 🛠️ Tecnologías Utilizadas

- **Flutter** - Framework UI multiplataforma
- **Firebase Authentication** - Autenticación de usuarios
- **Cloud Firestore** - Base de datos NoSQL en tiempo real
- **Provider** - State management
- **fl_chart** - Gráficos y visualizaciones
- **Material Design 3** - Sistema de diseño de Google

## 📋 Requisitos Previos

- Flutter SDK 3.0+
- Android Studio o VS Code
- Cuenta de Firebase
- Dispositivo Android o emulador

## 🚀 Instalación

Ver la guía completa de instalación en [INSTALLATION.md](INSTALLATION.md)

### Instalación Rápida

```bash
# 1. Instalar dependencias
flutter pub get

# 2. Generar archivos de localización
flutter gen-l10n

# 3. Ejecutar la aplicación
flutter run
```

## 🔥 Configuración de Firebase

1. Crea un proyecto en [Firebase Console](https://console.firebase.google.com/)
2. Registra tu app Android con el package name: `com.expensetracker.app`
3. Descarga `google-services.json` y colócalo en `android/app/`
4. Habilita Authentication (Email/Password) en Firebase Console
5. Crea una base de datos Firestore en modo test

Ver más detalles en [INSTALLATION.md](INSTALLATION.md)

## 📁 Estructura del Proyecto

```
lib/
├── core/               # Configuración central
│   ├── constants/     # Constantes
│   └── theme/         # Temas Material Design
├── models/            # Modelos de datos
├── providers/         # State management
├── screens/           # Pantallas de la app
├── services/          # Servicios (Firebase)
├── l10n/             # Traducciones
└── main.dart         # Punto de entrada
```

## 🎨 Capturas de Pantalla

*(Las capturas de pantalla se agregarán una vez que la app esté en ejecución)*

## 🌍 Idiomas Soportados

- 🇪🇸 Español
- 🇺🇸 English

## 💱 Monedas Soportadas

USD, EUR, UYU, ARS, BRL, CLP, MXN, GBP, JPY, CNY, y más...

## 📄 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

## 📞 Soporte

Si encuentras algún problema o tienes preguntas, por favor abre un issue en GitHub.

---

Desarrollado con ❤️ usando Flutter y Firebase
