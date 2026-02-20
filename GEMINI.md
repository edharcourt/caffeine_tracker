# Gemini Project Guidelines: BrewLog

This document provides AI-driven development context for the BrewLog Flutter project.

## Project Overview

BrewLog is a simple Flutter application designed to track caffeine consumption. The app presents a list of coffee drinks (e.g., Espresso, Latte) with timestamps.

- **Framework**: Flutter
- **Language**: Dart
- **UI**: Material 3
- **State Management**: Ephemeral state managed within a `StatelessWidget`.
- **Architecture**: A single-screen application with a main `BrewLogApp` widget, a `BrewLogHomePage` for the UI, and a `BrewLogEntry` data model.

## Building and Running

Use the standard Flutter CLI commands to manage the project.

- **Get dependencies**:
  ```sh
  flutter pub get
  ```

- **Run the app**:
  ```sh
  flutter run
  ```

- **Run tests**:
  ```sh
  flutter test
  ```

- **Build the app**:
  ```sh
  flutter build
  ```

## Development Conventions

Adhere to the following conventions to maintain code quality and consistency.

- **Formatting**:
  - Run `flutter format .` before committing.
  - **Preserve trailing commas** to improve auto-formatting and reduce diff noise, as requested.
- **Linting**:
  - The project uses the `flutter_lints` package.
  - Code is analyzed according to the rules in `analysis_options.yaml`.
  - Run `flutter analyze` to check for issues.
- **Immutability and Constructors**:
  - **Prefer `const` constructors** for widgets and data models where possible to leverage performance optimizations.
- **Testing**:
  - Widget tests are located in the `test/` directory.
  - Tests verify the presence of key UI elements and data.
