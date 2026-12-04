import 'package:material_ui/material_ui.dart';
import 'package:simple_calculator_project/constants/button_layout.dart';
import 'package:simple_calculator_project/widgets/calc_button.dart';
import 'package:simple_calculator_project/widgets/display.dart';

class CalculatorScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const Expanded(flex: 2, child: Display(text: '0')),
            for (final row in buttonRows)
              Expanded(
                child: Row(
                  children: [
                    for (final label in row)
                      Expanded(
                        child: CalcButton(label: label, onPressed: () {}),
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
