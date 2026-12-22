class Calculator {
  String display = "0";

  double _firstOperand = 0;
  String? _operator;
  bool _startNewNumber = false;

  static const List<String> _digits = [
    '0',
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '00',
  ];
  static const List<String> _operators = ['+', '-', '×', '÷'];

  void press(String label) {
    if (label == 'C') {
      _clear();
    } else if (_digits.contains(label)) {
      _pressDigit(label);
    } else if (_operators.contains(label)) {
      _pressOperator(label);
    } else if (label == '=') {
      _pressEquals();
    } else if (label == '⌫') {
      _sub();
    }
  }

  void _clear() {
    display = '0';
    _firstOperand = 0;
    _operator = null;
    _startNewNumber = false;
  }

  void _sub() {
    if (!_startNewNumber) {
      display = display.length > 1
          ? display.substring(0, display.length - 1)
          : "0";
    }
    if (display == "0") {
      _startNewNumber = true;
    }
  }

  void _pressDigit(String label) {
    if (_startNewNumber || display == '0') {
      display = label == '00' ? '0' : label;
      _startNewNumber = false;
    } else {
      display += label;
    }
  }

  void _pressOperator(String op) {
    final pending = _operator;
    final current = double.tryParse(display) ?? 0;

    if (pending != null && !_startNewNumber) {
      final result = _calculate(_firstOperand, current, pending);
      _firstOperand = result;
      display = _format(result);
    } else {
      _firstOperand = current;
    }

    _operator = op;
    _startNewNumber = true;
  }

  void _pressEquals() {
    final pending = _operator;
    if (pending == null) return;

    final current = double.tryParse(display) ?? 0;
    final result = _calculate(_firstOperand, current, pending);

    display = _format(result);
    _firstOperand = result;
    _operator = null;
    _startNewNumber = true;
  }

  double _calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return a / b;
      default:
        return b;
    }
  }

  String _format(double value) {
    if (!value.isFinite) return 'Error';
    if (value == value.truncateToDouble()) return value.toInt().toString();
    return value.toString();
  }
}
