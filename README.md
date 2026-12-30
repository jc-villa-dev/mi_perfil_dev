# Mi Perfil Dev — Fase 0

Aplicación introductoria desarrollada en **Flutter** como parte de la **Fase 0** de la ruta de crecimiento móvil.

## Objetivo

Construir una aplicación sencilla, limpia y mantenible aplicando:

- `flutter_riverpod` (**Riverpod 3**) como única dependencia externa, utilizando un único `NotifierProvider` (`ThemeModeNotifier`) para alternar entre tema claro y oscuro en tiempo de ejecución.
- Estado local con `StatefulWidget` para marcar y desmarcar tecnologías favoritas.
- Navegación básica con `Navigator.push` y `Navigator.pop` hacia una pantalla de resumen con las tecnologías filtradas como favoritas.
- Modelos inmutables con null safety y widgets reutilizables con Material 3.

## Estructura del proyecto

```text
lib/
├── data/
│   └── developer_data.dart
├── models/
│   ├── developer_profile.dart
│   └── skill.dart
├── providers/
│   └── theme_provider.dart
├── screens/
│   ├── profile_detail_screen.dart
│   └── profile_screen.dart
├── widgets/
│   ├── profile_header.dart
│   ├── section_header.dart
│   ├── skill_card.dart
│   └── theme_toggle_button.dart
└── main.dart
```

## Cómo ejecutarlo

```bash
flutter pub get
flutter run
flutter test
```

## Demo

https://github.com/user-attachments/assets/6379e27d-b10b-43b8-885e-b424f999060c




