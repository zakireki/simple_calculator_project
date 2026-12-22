import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:simple_calculator_project/constants/button_layout.dart';
import 'package:simple_calculator_project/logic/calculator.dart';
import 'package:simple_calculator_project/widgets/calc_button.dart';
import 'package:simple_calculator_project/widgets/display.dart';

class CalculatorScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final Calculator _calculator = Calculator();

  void _onButtonPressed(String label) {
    setState(() {
      _calculator.press(label);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(flex: 2, child: Display(text: _calculator.display)),
            for (final row in buttonRows)
              Expanded(
                child: Row(
                  children: [
                    for (final label in row)
                      Expanded(
                        child: CalcButton(
                          label: label,
                          onPressed: () {
                            _onButtonPressed(label);
                            HapticFeedback.vibrate();
                          },
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
