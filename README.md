# Simple Calculator (Flutter)

A simple calculator app built with Flutter and Dart.
This is a learning project, built step by step with a clean, class-based file structure.

## Features

- [x] Responsive layout that adapts to different phone sizes
- [x] Reusable button widget
- [ ] State management with StatefulWidget and setState
- [ ] Basic operations: addition, subtraction, multiplication, division
- [ ] Clear, backspace, percentage and decimal support
- [ ] Input length limit and result rounding

## Project Structure

lib/
├── main.dart                      # App entry point
├── constants/
│   └── button_layout.dart         # Button labels and operators
├── screens/
│   └── calculator_screen.dart     # Main screen and state
├── widgets/
│   ├── display.dart               # Result display
│   └── calc_button.dart           # Reusable calculator button
└── logic/
    └── calculator.dart            # Calculation logic (coming soon)
## Getting Started

Make sure [Flutter](https://docs.flutter.dev/get-started/install) is installed, then:

git clone <your-repository-url>
cd simple_calculator_project
flutter pub get
flutter run
If you use [FVM](https://fvm.app), run the same commands with the fvm prefix
(for example fvm flutter run).

## What I Learned

- Building layouts with Column, Row and Expanded
- Avoiding widget overflow with FittedBox and SafeArea
- Using collection for in Dart to build widgets from a list
- Managing UI state with setState
- Organizing code into separate files and classes

## License

This project is licensed under the MIT License.
