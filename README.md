# Brewly — Flutter Coffee Ordering UI

A lightweight two-screen Android coffee-ordering app built with **Flutter** and **Dart**.
<img width="1280" height="1120" alt="app_ui_preview" src="https://github.com/user-attachments/assets/f1e1794d-bd97-442a-a435-7fe6d983418f" />



## Screens

1. **Welcome Screen**
   - Brewly branding and coffee illustration.
   - Short tagline.
   - Get Started and Sign In buttons.
   - Both buttons open the Home screen.
   - <img width="480" height="1040" alt="welcome_screen_preview" src="https://github.com/user-attachments/assets/643e4e50-e53e-4e96-80d5-f95802bbf939" />


2. **Home Screen**
   - Greeting and profile icon.
   - Search field for drinks.
   - All / Coffee / Tea / Cold category filters.
   - Drink cards with descriptions and prices.
   - Add-to-cart buttons.
   - Favorites and Cart tabs with basic local state.
   - <img width="480" height="1040" alt="home_screen_preview" src="https://github.com/user-attachments/assets/4785669b-43ff-4af8-8f0f-bf93924e8df6" />


## Features

- Responsive Flutter layouts.
- Navigation from Welcome to Home.
- Search and category filtering.
- Add drinks to the cart and see the cart count.
- Save and remove favorite drinks.
- No Firebase, backend, or external packages required.

## Project structure

```text
brewly/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── drink.dart
│   ├── screens/
│   │   ├── welcome_screen.dart
│   │   └── home_screen.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── widgets/
│       └── drink_card.dart
├── screenshots/
│   ├── welcome_screen_preview.png
│   ├── home_screen_preview.png
│   ├── app_ui_preview.png
│   └── android_studio_layout_preview.png
├── pubspec.yaml
└── README.md
```

## Run in Android Studio

This source bundle contains the Flutter application source files. To generate the native Android/Gradle folders on your computer:

1. Install Flutter and Android Studio.
2. Open Android Studio.
3. Select **New Flutter Project** and create a project named `brewly`.
4. Replace the generated `lib` folder with the `lib` folder from this bundle.
5. Replace the generated `pubspec.yaml` with this bundle's `pubspec.yaml`.
6. Open the project terminal and run:

   ```bash
   flutter pub get
   flutter run
   ```

7. Select an Android emulator or connect an Android phone with USB debugging enabled.

You can also run `setup_project.ps1` from this bundle in Windows PowerShell if Flutter is already installed. It creates the Flutter project and copies the source files into it.

## GitHub

For a clean GitHub repository, upload the generated `brewly` project folder after running the setup steps above. Include the `lib`, `android`, `pubspec.yaml`, `README.md`, and `screenshots` folders/files.

## Important note about screenshots

The images in `screenshots/` are **visual UI previews** created to show the intended layout. They are not captured from a live Android emulator or Android Studio session. Capture a real run screenshot from your own Android Studio after launching the app.
