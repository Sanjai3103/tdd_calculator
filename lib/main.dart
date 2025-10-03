import 'package:flutter/material.dart';
import 'package:tdd_calculator/string_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TDD String Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const StringCalculatorPage(),
    );
  }
}

class StringCalculatorPage extends StatefulWidget {
  const StringCalculatorPage({super.key});

  @override
  State<StringCalculatorPage> createState() => _StringCalculatorPageState();
}

class _StringCalculatorPageState extends State<StringCalculatorPage> {
  final TextEditingController _controller = TextEditingController();
  final StringCalculator _calculator = StringCalculator();
  String? _resultText;
  String? _errorText;

  void _compute() {
    setState(() {
      _errorText = null;
      _resultText = null;
      try {
        final int result = _calculator.add(_controller.text);
        _resultText = 'Result: $result';
      } catch (e) {
        _errorText = e.toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('String Calculator'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text('Enter numbers string:'),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'e.g. 1,2,3 or 1\n2,3 or //;\\n1;2',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _compute,
              child: const Text('Compute Sum'),
            ),
            const SizedBox(height: 12),
            if (_resultText != null)
              Text(
                _resultText!,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            if (_errorText != null)
              Text(_errorText!, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
