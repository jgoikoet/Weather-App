[Leer en Español 🇪🇸](README.es.md)

# 🌦️ Advanced Weather App (`mobileModule03_PRO`)

A cross-platform weather application built with **Flutter** that provides detailed forecasts, dynamic data visualization charts, location search, and real-time geolocation.

## Screenshots

<table> 
  <tr>
    <td width="33%" align="center"><img src="docs/currently.jpeg" alt="Currently" /></td>
    <td width="33%" align="center"><img src="docs/hours.jpeg" alt="Hours" /></td>
    <td width="33%" align="center"><img src="docs/weekly.jpeg" alt="Weekly" /></td>
  </tr>
</table>

## ✨ Key Features

* **📍 Real-Time Geolocation (GPS):** Automatically retrieves the user's coordinates to display current, hourly, and weekly weather for their exact location.
* **🔍 Smart Location Search:** Search bar with autocomplete and dynamic list building to look up forecasts for any city worldwide.
* **📊 Interactive Weather Charts:**
  * Temperature evolution throughout the day (`today_graphic`).
  * Comparative maximum and minimum temperature charts for the entire week (`week_graphic`).
* **🕒 Detailed Forecast:**
  * **Currently:** Temperature, weather conditions, and custom SVG icons.
  * **Today:** Dynamic hour-by-hour breakdown.
  * **Weekly:** Extended multi-day weather outlook.
* **🛡️ Robust Error Handling:** Dedicated screens and indicators to gracefully handle lack of internet connection, denied GPS permissions, or unfound locations.
* **📱 Cross-Platform Support:** Configured to run on Android, iOS, Web, Linux, macOS, and Windows.

## 📂 Project Structure

The main source code is modularly organized inside the `lib/` directory:

```text
lib/
├── app_bar/                     # Top bar components (search input, GPS button)
├── gps/                         # GPS coordinate retrieval and state management
├── graphics_info/               # Daily and weekly chart generators
├── locations/                   # City search logic and list builders
├── weather/                     # Weather API logic and forecast views
│   ├── buttons/                 # Custom navigation and action buttons
│   └── weather_colums_creators/ # UI builders for current, hourly, weekly, and error states
└── main.dart                    # Application entry point
```

Additionally, the `assets/` folder includes custom vector icons (`SVG`) mapped to weather codes (sunny, cloudy, rain, thunderstorm, snow, fog, etc.) as well as background images.

## 🚀 Prerequisites & Installation

Before running the project, ensure you have the Flutter SDK and the required platform-specific build tools installed.

1. **Clone the repository or extract the project:**
   ```bash
   cd mobileModule03_PRO
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Verify Permissions (for mobile targets):**
   * **Android:** Ensure `AndroidManifest.xml` includes `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, and `INTERNET` permissions.
   * **iOS / macOS:** Make sure `Info.plist` contains the location usage description keys (`NSLocationWhenInUseUsageDescription`).

4. **Run the application:**
   ```bash
   flutter run
   ```

## 🛠️ Tech Stack

* **Framework:** [Flutter](https://flutter.dev/) & Dart
* **Geolocation:** `geolocator` (configured for mobile and desktop platforms)
* **Graphics & Assets:** Vector graphics (`SVG`) support and time-series data visualization.

## 📝 Development Notes

* Before pushing changes to a Git repository, ensure `.gitignore` remains active to exclude temporary build caches and local environment files (such as `.dart_tool/` and `android/.gradle/`).