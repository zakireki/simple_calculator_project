import 'package:material_ui/material_ui.dart';
import 'package:simple_calculator_project/constants/button_layout.dart';
import 'package:simple_calculator_project/widgets/calc_button.dart';
import 'package:simple_calculator_project/widgets/display.dart';

class CalculatorScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';

  void _onButtonPressed(String label) {
    setState(() {
      if (label == 'C') {
        _display = '0';
      } else if (_display == "0") {
        _display = label;
      } else {
        _display += label;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(flex: 2, child: Display(text: _display)),
            for (final row in buttonRows)
              Expanded(
                child: Row(
                  children: [
                    for (final label in row)
                      Expanded(
                        child: CalcButton(
                          label: label,
                          onPressed: () => _onButtonPressed(label),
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
