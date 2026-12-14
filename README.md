# 🌤️ ClimaApp – Aplicación de consulta del clima

## 1. Descripción del proyecto

**ClimaApp** es una aplicación desarrollada en Flutter y Dart que permite consultar información meteorológica de diferentes ciudades del mundo. Consume datos de la API Open-Meteo y presenta información como temperatura, humedad, velocidad del viento y sensación térmica.

La aplicación incorpora búsqueda de ciudades, gestión de favoritos y consulta detallada de las condiciones climáticas.

## 2. Datos del autor

| Información | Datos |
|---|---|
| Estudiante | [Harold Ulises Lopez Mite] |
| Asignatura | [Desarrollo de Aplicaciones Moviles] |
| Docente | Gregorio Cruz |




## 3. Funcionalidades implementadas

- Consulta del clima actual de una ciudad.
- Búsqueda dinámica de ciudades.
- Selección de ciudades y actualización de información meteorológica.
- Visualización de temperatura en grados Celsius.
- Consulta de humedad relativa.
- Visualización de velocidad del viento.
- Consulta de sensación térmica.
- Identificación de condiciones meteorológicas.
- Sistema de ciudades favoritas.
- Almacenamiento local de favoritos.
- Navegación entre las secciones Inicio, Favoritos y Detalles.
- Indicadores de carga durante las solicitudes.
- Manejo de errores y opción para volver a intentar la consulta.

## 4. Tecnologías y paquetes utilizados

| Tecnología | Aplicación en el proyecto |
|---|---|
| Flutter | Desarrollo de la interfaz multiplataforma. |
| Dart | Lenguaje de programación. |
| Provider | Administración y comunicación del estado entre pantallas. |
| HTTP | Consumo de servicios web REST. |
| SharedPreferences | Almacenamiento local de ciudades favoritas. |
| Open-Meteo | Servicio de información meteorológica. |
| JSON | Intercambio y procesamiento de datos. |
| Git y GitHub | Control de versiones y alojamiento del proyecto. |
| Visual Studio Code | Entorno de desarrollo. |

### Paquetes principales

- `provider`
- `http`
- `shared_preferences`

## 5. Instalación y ejecución

### Requisitos previos

- Flutter SDK instalado.
- Dart SDK.
- Visual Studio Code o Android Studio.
- Git instalado.
- Conexión a Internet.

### Clonar el repositorio

```bash
git clone https://github.com/TU-USUARIO/TU-REPOSITORIO.git
```

Ingresar a la carpeta del proyecto:

```bash
cd TU-REPOSITORIO
```

Instalar las dependencias:

```bash
flutter pub get
```

Verificar el proyecto:

```bash
flutter analyze
```

Ejecutar la aplicación:

```bash
flutter run
```

## 6. Investigación aplicada: administración de estados con Provider

### Tema investigado

Se investigó el uso de Provider como herramienta de administración de estados en aplicaciones desarrolladas con Flutter.

Provider permite compartir información entre diferentes widgets sin tener que pasar los datos manualmente por múltiples niveles de la interfaz.

### Aplicación en ClimaApp

En el proyecto se implementó Provider mediante la clase `WeatherProvider`, que extiende de `ChangeNotifier`.

Esta clase administra la información meteorológica, las búsquedas de ciudades, los estados de carga, los errores y la lista de ciudades favoritas.

En `main.dart` se utiliza `ChangeNotifierProvider` para proporcionar una instancia de `WeatherProvider` a las diferentes pantallas.

Ejemplo de implementación:

```dart
ChangeNotifierProvider(
  create: (_) => WeatherProvider()
    ..loadWeather()
    ..loadFavorites(),
  child: const ClimaApp(),
)
```

Para acceder a los datos y actualizar la interfaz se utiliza `Consumer<WeatherProvider>`.

```dart
Consumer<WeatherProvider>(
  builder: (context, provider, child) {
    return Text(provider.city);
  },
)
```

Cuando se ejecuta `notifyListeners()`, los widgets que escuchan los cambios pueden reconstruirse y mostrar la información actualizada.

### Beneficios obtenidos

- Centralización de la información de la aplicación.
- Actualización automática de las interfaces.
- Comunicación entre las pantallas.
- Mejor organización del código.
- Administración de los datos meteorológicos y favoritos desde un mismo proveedor.

### Fuentes consultadas

1. Flutter. (s. f.). *Simple app state management*. https://docs.flutter.dev/data-and-backend/state-mgmt/simple

2. Dart and Flutter packages. (s. f.). *Provider package*. https://pub.dev/packages/provider

3. Flutter. (s. f.). *shared_preferences package*. https://pub.dev/packages/shared_preferences

4. Open-Meteo. (s. f.). *Weather Forecast API*. https://open-meteo.com/en/docs

5. Open-Meteo. (s. f.). *Geocoding API*. https://open-meteo.com/en/docs/geocoding-api

## 7. Colaboración y control de versiones

El desarrollo del proyecto utiliza Git y GitHub para gestionar el código fuente y realizar el seguimiento de los cambios.

Se contempla el trabajo colaborativo mediante:

- Creación de ramas para desarrollar mejoras.
- Registro de cambios mediante commits.
- Creación y revisión de Pull Requests.
- Incorporación de mejoras al repositorio.
- Revisión del código de otros integrantes.



## 8. Declaración de uso de inteligencia artificial

Durante el desarrollo de ClimaApp se utilizó inteligencia artificial como herramienta de apoyo para comprender conceptos de programación, revisar fragmentos de código, resolver dificultades técnicas y mejorar la organización del proyecto.

La implementación, adaptación, ejecución y comprobación de las funcionalidades fueron realizadas durante el proceso de desarrollo del estudiante.

Se reconoce el uso de estas herramientas como apoyo académico y tecnológico, manteniendo la responsabilidad sobre el código y el resultado final presentado.



**Proyecto académico – ClimaApp**

Desarrollado con Flutter y Dart.

