import 'package:flutter/material.dart';
import 'package:tdd_calculator/calculator_logic.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final CalculatorLogic _logic = CalculatorLogic();

  void _onKey(String key) {
    setState(() {
      _logic.press(key);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: const Text('Calculator'),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomRight,
                child: Text(
                  _logic.display,
                  style: theme.textTheme.displayMedium,
                ),
              ),
            ),
          ),
          _buildKeyboard(),
        ],
      ),
    );
  }

  Widget _buildKeyboard() {
    final List<List<String>> keys = <List<String>>[
      <String>['AC', 'C', '÷', '×'],
      <String>['7', '8', '9', '-'],
      <String>['4', '5', '6', '+'],
      <String>['1', '2', '3', '='],
      <String>['0', '0', '.', '='], // duplicate '0' to widen button
    ];
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: keys.map((row) => _buildRow(row)).toList(),
      ),
    );
  }

  Widget _buildRow(List<String> rowKeys) {
    return Row(
      children: rowKeys.map((k) => _buildKey(k)).toList(),
    );
  }

  Widget _buildKey(String label) {
    final bool isOp = <String>{'+', '-', '×', '÷', '='}.contains(label);
    final bool isWideZero = label == '0';
    return Expanded(
      flex: isWideZero ? 2 : 1,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => _onKey(label),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 18),
            backgroundColor: isOp ? Colors.orange : null,
          ),
          child: Text(
            label,
            style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}

