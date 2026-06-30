# finac

Una interfaz de usuario de banca móvil y gestión financiera premium desarrollada en **Flutter**. Este proyecto está diseñado meticulosamente para demostrar capacidades avanzadas en el desarrollo de interfaces dinámicas, poniendo especial énfasis en las **animaciones coreográficas, interpolaciones suaves y microinteracciones fluidas** sin penalizar la tasa de refresco (FPS) del dispositivo.

### Demo en Video
🎬 [Haz clic aquí para ver el video demostrativo de la aplicación](https://www.linkedin.com/posts/gtmiguel_flutter-riverpod-activity-7338944668669308929-YBYr?utm_source=share&utm_medium=member_desktop&rcm=ACoAADTbuDQBe1AaDFke7oU3qGmdpr_VGw0WTVM)

### Inspiración del Diseño
Animaciones suaves

![Diseño de Referencia](https://raw.githubusercontent.com/gugu-async/finac/refs/heads/main/ui.png) 


> ⚠️ **Nota de Propósito:** Este repositorio es una **Prueba de Concepto (PoC)** enfocada exclusivamente en el diseño de arquitectura visual (UI/UX) y animaciones de alta fidelidad en el cliente. Siéntete libre de clonarlo, modificarlo y usar sus componentes de animación como base para tus propios desarrollos.

---

## 🚀 Características Clave y Flujos de Animación (UI)

La aplicación implementa una narrativa visual fluida que guía al usuario a través de tres pantallas principales:

### 1. Tablero Principal (Dashboard Financiero)
- **Control de Privacidad:** Despliegue del monto actual disponible en la cuenta con la opción interactiva de ocultar/mostrar el saldo de manera segura.
- **Acciones Rápidas (Fintech CTAs):** Barra de herramientas operativa con transiciones limpias para las acciones de: `Send` (Enviar), `Withdraw` (Retirar), `Invest` (Invertir) y `Add` (Fondear).
- **Historial de Actividad:** Listado dinámico de las transacciones más recientes, incluyendo categorización de pagos de servicios.
- **Tarjetas de Promoción Integradas:** *Widgets* informativos estilizados (ej. *Weekly Spending $320*) diseñados para entregar *insights* rápidos de consumo.
- **Navegación Coreografiada:** Una barra de navegación inferior (*Bottom Navigation Bar*) táctil. Al cargar o alternar elementos de esta pantalla, todos los componentes emergen e interactúan mediante animaciones suaves coordinadas.

### 2. Flujo de Transferencia Avanzado (Send Module)
- **Directorio de Contactos:** Al activar la opción `Send`, se despliega una lista de destinatarios recurrentes mostrando el nombre, logotipo/tipo de banco y el número de cuenta.
- **Interfaz de Confirmación de Fondos:** Al seleccionar un contacto, la UI genera una transición limpia hacia un panel de transferencia que contrasta visualmente la tarjeta de la cuenta origen con la cuenta destino.
- **Captura de Datos Dinámica:** Campos de entrada estilizados para ingresar el monto y un campo opcional para el concepto o nota de la transacción.

### 3. Comprobante Digital Animado (Transaction Ticket)
- **Resumen Detallado:** Pantalla final que actúa como el *ticket* oficial de la transacción, exponiendo los metadatos más relevantes de la transferencia de forma limpia y legible.
- **Éxito Visual (Friendly Animation):** El comprobante se despliega acompañado de una animación amigable y sumamente suave que simula la impresión o validación del ticket, cerrando el flujo con una excelente percepción de seguridad y modernidad (UX).

---
## 🛠️ Requisitos del Sistema y Tecnologías

El proyecto saca provecho de las optimizaciones modernas del lenguaje Dart, específicamente de los **Constructor Tear-offs** (inferencia de tipos en constructores implícitos como funciones de primera clase). Debido a esto, se establecen los siguientes requisitos mínimos de SDK:

- **Dart SDK:** `>= 2.15.0`
- **Flutter SDK:** `>= 2.8.0`

### Dependencias Principales

- **[Flutter Riverpod](https://pub.dev/packages/flutter_riverpod):** Utilizado para la gestión del estado global del tema (`ThemeMode`), garantizando desacoplamiento, testabilidad y renderizado eficiente.

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  flutter_riverpod: ^3.3.2
  google_fonts: ^8.1.0
  flutter_svg: ^2.3.0
  intl: ^0.20.3
```