import 'package:material_ui/material_ui.dart';

class Display extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .bottomRight,
      padding: const EdgeInsets.all(24),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 50)),
      ),
    );
  }
}
