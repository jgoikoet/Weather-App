[Read in English 🇬🇧](README.md)

# 🌦️ Advanced Weather App (`mobileModule03_PRO`)

Una aplicación meteorológica multiplataforma desarrollada en **Flutter** que ofrece pronósticos del tiempo detallados, visualización de datos mediante gráficos dinámicos, búsqueda de ubicaciones y geolocalización en tiempo real.

## Screenshots

<table> 
  <tr>
    <td width="33%" align="center"><img src="docs/currently.jpeg" alt="Currently" /></td>
    <td width="33%" align="center"><img src="docs/hours.jpeg" alt="Hours" /></td>
    <td width="33%" align="center"><img src="docs/weekly.jpeg" alt="Weekly" /></td>
  </tr>
</table>

## ✨ Características Principales

* **📍 Geolocalización en Tiempo Real (GPS):** Obtención automática de las coordenadas del usuario para mostrar el clima actual, por horas y semanal de su ubicación exacta.
* **🔍 Búsqueda Inteligente de Ubicaciones:** Barra de búsqueda con autocompletado y listado dinámico para consultar el pronóstico de cualquier ciudad del mundo.
* **📊 Gráficos Meteorológicos Interactivos:**
  * Visualización de la evolución de temperaturas a lo largo del día (`today_graphic`).
  * Gráficos comparativos de temperaturas máximas y mínimas para toda la semana (`week_graphic`).
* **🕒 Pronóstico Detallado:**
  * **Actual (Currently):** Temperatura, condiciones climáticas e iconos SVG personalizados.
  * **Hoy (Today):** Desglose dinámico hora a hora.
  * **Semanal (Weekly):** Previsión extendida de los próximos días.
* **🛡️ Manejo Robusto de Errores:** Pantallas e indicadores específicos para gestionar la falta de conexión a internet, permisos de GPS denegados o ubicaciones no encontradas.
* **📱 Soporte Multiplataforma:** Configurado para ejecutarse en Android, iOS, Web, Linux, macOS y Windows.

## 📂 Estructura del Proyecto

El código fuente principal se encuentra organizado de manera modular dentro de la carpeta `lib/`:

```text
lib/
├── app_bar/                     # Componentes de la barra superior (buscador, botón GPS)
├── gps/                         # Lógica de obtención y gestión de coordenadas GPS
├── graphics_info/               # Generación de gráficos diarios y semanales
├── locations/                   # Búsqueda y construcción de listas de ciudades
├── weather/                     # Lógica de API meteorológica y vistas de pronóstico
│   ├── buttons/                 # Botones personalizados de navegación/acción
│   └── weather_colums_creators/ # Constructores de UI para clima actual, por horas, semanal y errores
└── main.dart                    # Punto de entrada de la aplicación
```

Además, cuenta con una carpeta `assets/` que incluye iconos vectoriales (`SVG`) personalizados para cada código meteorológico (soleado, nublado, lluvia, tormenta, nieve, niebla, etc.) e imágenes de fondo.

## 🚀 Requisitos Previos e Instalación

Antes de ejecutar el proyecto, asegúrate de tener instalado el SDK de Flutter y las herramientas correspondientes a tu plataforma destino.

1. **Clonar el repositorio o descomprimir el proyecto:**
   ```bash
   cd mobileModule03_PRO
   ```

2. **Instalar las dependencias:**
   ```bash
   flutter pub get
   ```

3. **Configurar permisos (si ejecutas en móvil):**
   * **Android:** Verifica que `AndroidManifest.xml` incluya los permisos `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION` e `INTERNET`.
   * **iOS / macOS:** Asegúrate de que `Info.plist` contenga las claves de descripción de uso de ubicación (`NSLocationWhenInUseUsageDescription`).

4. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```

## 🛠️ Tecnologías y Herramientas

* **Framework:** [Flutter](https://flutter.dev/) & Dart
* **Geolocalización:** `geolocator` (integrado para plataformas móviles y de escritorio)
* **Recursos Gráficos:** Soporte para gráficos vectoriales (`SVG`) y visualización de series temporales.

## 📝 Notas de Desarrollo

* Si deseas limpiar archivos temporales o cachés de compilación antes de subir el proyecto a un repositorio Git, asegúrate de mantener activo el archivo `.gitignore` (especialmente para carpetas como `.dart_tool/` y `android/.gradle/`).