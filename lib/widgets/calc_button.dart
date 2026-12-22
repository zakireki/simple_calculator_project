import 'package:material_ui/material_ui.dart';
import 'package:simple_calculator_project/constants/button_layout.dart';

class CalcButton extends StatelessWidget {
  const new({super.key, required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  bool get isOperator => operators.contains(label);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isOperator ? Colors.orange : Colors.grey[850],
          foregroundColor: const Color.fromARGB(255, 240, 239, 239),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onPressed,
        child: FittedBox(child: Text(label, style: TextStyle(fontSize: 40))),
      ),
    );
  }
}
