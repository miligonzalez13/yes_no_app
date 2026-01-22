# Yes No App 

**Yes No App** es una aplicación de chat desarrollada en Flutter que utiliza la API de [yesno.wtf](https://yesno.wtf/) para responder a cualquier pregunta con un "Sí", "No" o "Tal vez", acompañado de un GIF animado.

Este proyecto fue optimizado para resolver problemas de compatibilidad en entornos modernos de desarrollo (Windows 11/VS 2026) y gestión de seguridad SSL.

## Características

 **Chatbot Interactivo:** Respuestas automáticas basadas en peticiones HTTP.
 **Personalización:** Sistema de cambio de nombre de contacto mediante `ContactProvider`.
 **Diseño Moderno:** Interfaz con tema oscuro, burbujas de chat personalizadas y soporte para GIFs.
 **Indicadores de Estado (Checks):** Implementación visual de estados de mensaje (Enviado/Leído) en las burbujas de chat del usuario.
 **Arquitectura Limpia:** Organización de carpetas por dominio, infraestructura y presentación.
 **Gestión de Estado:** Arquitectura basada en `Provider` para una comunicación fluida entre la lógica de negocio y la UI.

## Tecnologías y Soluciones Técnicas

 **Gestión de Estado:** `Provider` para manejar mensajes y datos del contacto.
 **Peticiones HTTP:** Librería `Dio` con mappers personalizados.
 **Fix de Seguridad:** Implementación de `HttpOverrides` global en `main.dart` para solucionar errores de certificados SSL (`CERTIFICATE_VERIFY_FAILED`).
 **UI Dinámica:** Uso de `loadingBuilder` para mostrar el estado de carga del GIF con el nombre del contacto actual.

## Estructura del Proyecto

El proyecto sigue una estructura organizada para facilitar el mantenimiento:
- `lib/config/dominio`: Entidades de mensaje.
- `lib/config/helpers`: Clases de apoyo (API Helpers y Temas).
- `lib/config/infraestructura`: Modelos y mappers de datos.
- `lib/presentacion`: Pantallas, proveedores y widgets personalizados.

## Cómo empezar

1.  Clona este repositorio:
    ```bash
    git clone [https://github.com/miligonzalez13/yes_no_app.git](https://github.com/miligonzalez13/yes_no_app.git)
    ```
2.  Instala las dependencias:
    ```bash
    flutter pub get
    ```
3.  Si tienes errores de caché por cambio de versión de Visual Studio, ejecuta:
    ```bash
    flutter clean
    ```
4.  Lanza la aplicación:
    ```bash
    flutter run
    ```

---
Desarrollado como parte del aprendizaje avanzado en Flutter.