class CalculatorLogic {
  String _currentInput = '0';

  double? _accumulator;

  String? _pendingOp;

  bool _overwrite = false;

  String get display => _currentInput;

  void press(String key) {
    if (_isDigit(key)) {
      _pressDigit(key);
      return;
    }
    switch (key) {
      case '.':
        _pressDecimal();
        break;
      case '+':
      case '-':
      case '×':
      case '÷':
        _pressOperator(key);
        break;
      case '=':
        _pressEquals();
        break;
      case 'C':
        _pressClear();
        break;
      case 'AC':
        _pressAllClear();
        break;
      default:
        // ignore unsupported keys
        break;
    }
  }

  bool _isDigit(String key) => key.length == 1 && '0123456789'.contains(key);

  void _pressDigit(String d) {
    if (_overwrite || _currentInput == '0') {
      _currentInput = d;
      _overwrite = false;
      return;
    }
    _currentInput += d;
  }

  void _pressDecimal() {
    if (_overwrite) {
      _currentInput = '0.';
      _overwrite = false;
      return;
    }
    if (!_currentInput.contains('.')) {
      _currentInput += '.';
    }
  }

  void _pressOperator(String op) {
    final double current = _toNumber(_currentInput);
    if (_accumulator == null) {
      _accumulator = current;
    } else if (_pendingOp != null && !_overwrite) {
      _accumulator = _compute(_accumulator!, current, _pendingOp!);
      _currentInput = _format(_accumulator!);
    }
    _pendingOp = op;
    _overwrite = true;
  }

  void _pressEquals() {
    if (_pendingOp == null || _accumulator == null) {
      return;
    }
    final double current = _toNumber(_currentInput);
    final double result = _compute(_accumulator!, current, _pendingOp!);
    _currentInput = _format(result);
    _accumulator = result;
    _pendingOp = null;
    _overwrite = true;
  }

  void _pressClear() {
    _currentInput = '0';
    _overwrite = false;
  }

  void _pressAllClear() {
    _currentInput = '0';
    _accumulator = null;
    _pendingOp = null;
    _overwrite = false;
  }

  double _toNumber(String s) => double.tryParse(s) ?? 0.0;

  double _compute(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return b == 0 ? double.nan : a / b;
      default:
        return b;
    }
  }

  String _format(double value) {
    if (value.isNaN || value.isInfinite) {
      return value.toString();
    }
    final String asStr = value.toStringAsFixed(10);
    // trim trailing zeros and dot
    String trimmed = asStr;
    while (trimmed.contains('.') &&
        (trimmed.endsWith('0') || trimmed.endsWith('.'))) {
      trimmed =
          trimmed.endsWith('.')
              ? trimmed.substring(0, trimmed.length - 1)
              : trimmed.substring(0, trimmed.length - 1);
      if (!trimmed.contains('.')) break;
      if (!trimmed.endsWith('0') && !trimmed.endsWith('.')) break;
      if (trimmed.endsWith('.')) {
        trimmed = trimmed.substring(0, trimmed.length - 1);
        break;
      }
    }
    if (trimmed.isEmpty) return '0';
    return trimmed;
  }
}
