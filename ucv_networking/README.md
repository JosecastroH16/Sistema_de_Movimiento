# Ucv Networking

Aplicación móvil profesional para supervisar y controlar un **sistema inteligente de detección de movimiento en tiempo real**.

## Características

- **Dashboard (Inicio):** estado del sistema, eventos del día, última detección, nivel de actividad, gráfico horario y conexión del dispositivo.
- **Eventos:** historial cronológico con filtro por fecha.
- **Control:** activar/desactivar, sensibilidad, horarios y notificaciones.
- **Información:** datos del dispositivo, estadísticas y versión del sistema.

## Diseño

- Paleta: azul oscuro, blanco y verde para estados activos.
- Estilo IoT / Smart Home con tarjetas, sombras suaves e iconos Material Design.
- Navegación inferior con 4 pestañas.

## Requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.16 o superior
- Android Studio / VS Code / Cursor con extensión Flutter

## Ver ahora (sin instalar Flutter)

### Con Go Live (Live Server) en Cursor / VS Code

1. Instala la extensión **Live Server** si no la tienes (Cursor te la puede sugerir).
2. Abre **`index.html`** en la raíz del proyecto (`Sistema redes2/index.html`).
3. Clic en **Go Live** (abajo a la derecha) o clic derecho en el archivo → **Open with Live Server**.
4. Se abrirá en el navegador, por ejemplo: `http://127.0.0.1:5500`

También funciona si tienes abierto cualquier archivo dentro de `ucv_networking/` (hay un `index.html` ahí también).

### Sin Live Server

Abre en el navegador: **`preview/index.html`** (doble clic).

## Ejecutar app móvil (Flutter)

Si es la primera vez y faltan carpetas `android/` e `ios/`, genera la estructura de plataforma:

```bash
cd ucv_networking
flutter create . --org com.ucv --project-name ucv_networking
flutter pub get
flutter run
```

## Estructura

```
lib/
├── main.dart
├── app.dart
├── models/          # SystemStatus, MotionEvent, SystemConfig
├── providers/       # MotionProvider (estado global)
├── services/        # MotionService (simulación en tiempo real)
├── screens/         # Dashboard, Eventos, Control, Info
├── theme/           # Colores y tema oscuro
└── widgets/         # Componentes reutilizables
```

## Conectar hardware real

El servicio `MotionService` incluye simulación de detecciones cada 8 segundos. Para conectar un ESP32, Arduino o backend MQTT/REST, reemplaza la lógica en `lib/services/motion_service.dart` con llamadas HTTP o suscripciones a tu broker.

## Versión

**Ucv Networking v1.0.0**
