# Simple Calculator (Flutter)

A simple calculator app built with Flutter and Dart.
This is a learning project, built step by step with a clean, class-based file structure.

## Features

- [x] Responsive layout that adapts to different phone sizes
- [x] Reusable button widget
- [x] State management with StatefulWidget and setState
- [x] Basic operations: addition, subtraction, multiplication, division
- [x] Clear button to reset the calculator
- [ ] Backspace, percentage and decimal support
- [ ] Input length limit and result rounding

## Project Structure

```
lib/
|-- main.dart                    # App entry point
|-- constants/
|   `-- button_layout.dart       # Button labels and operators
|-- screens/
|   `-- calculator_screen.dart   # Main screen and state
|-- widgets/
|   |-- display.dart             # Result display
|   `-- calc_button.dart         # Reusable calculator button
`-- logic/
    `-- calculator.dart          # Calculation logic
```

## Getting Started

Make sure [Flutter](https://docs.flutter.dev/get-started/install) is installed, then:

```bash
gh repo clone zakireki/simple_calculator_project
cd simple_calculator_project
flutter pub get
flutter run
```

If you use [FVM](https://fvm.app), run the same commands with the fvm prefix
(for example `fvm flutter run`).

## What I Did

- Built the calculator layout with Column, Row and Expanded
- Made the layout responsive using FittedBox and SafeArea
- Created a reusable button widget (`CalcButton`) and built the buttons from a list
- Managed the display and the current operation with setState
- Split the code into constants, screens, widgets and logic
- Added the four basic operations
- Added a Clear button to reset the display and the current operation

## What I Will Do

- Add a backspace button to delete one digit at a time
- Add percentage and decimal support
- Limit the input length and round long results

## License

This project is licensed under the MIT License.
