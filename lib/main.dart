import 'package:flutter/material.dart';

void main() {
  runApp(const LanskoyCalc());
}

class LanskoyCalc extends StatelessWidget {
  const LanskoyCalc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lanskoy Calc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _output = '0';
  String _currentNumber = '0';
  String _previousNumber = '';
  String _operation = '';
  bool _replaceCurrentNumber = false;

  void _numberPressed(String number) {
    setState(() {
      if (_currentNumber == '0' || _replaceCurrentNumber) {
        _currentNumber = number;
        _replaceCurrentNumber = false;
      } else {
        _currentNumber += number;
      }

      _output = _currentNumber;
    });
  }

  void _operationPressed(String operation) {
    if (_operation.isNotEmpty && !_replaceCurrentNumber) {
      final double? result = _evaluateCurrentOperation();

      if (result == null) {
        _showError();
        return;
      }

      final String formattedResult = _formatNumber(result);

      setState(() {
        _output = formattedResult;
        _currentNumber = formattedResult;
        _previousNumber = formattedResult;
        _operation = operation;
        _replaceCurrentNumber = true;
      });
      return;
    }

    setState(() {
      _previousNumber = _currentNumber;
      _operation = operation;
      _replaceCurrentNumber = true;
    });
  }

  void _calculate() {
    if (_previousNumber.isEmpty || _operation.isEmpty) {
      return;
    }

    final double? result = _evaluateCurrentOperation();

    if (result == null) {
      _showError();
      return;
    }

    final String formattedResult = _formatNumber(result);

    setState(() {
      _output = formattedResult;
      _currentNumber = formattedResult;
      _previousNumber = '';
      _operation = '';
      _replaceCurrentNumber = true;
    });
  }

  double? _evaluateCurrentOperation() {
    final double? firstNumber = double.tryParse(_previousNumber);
    final double? secondNumber = double.tryParse(_currentNumber);

    if (firstNumber == null || secondNumber == null) {
      return null;
    }

    switch (_operation) {
      case '+':
        return firstNumber + secondNumber;
      case '-':
        return firstNumber - secondNumber;
      case '*':
        return firstNumber * secondNumber;
      case '/':
        return secondNumber == 0 ? null : firstNumber / secondNumber;
      default:
        return null;
    }
  }

  void _showError() {
    setState(() {
      _output = 'Ошибка';
      _currentNumber = '0';
      _previousNumber = '';
      _operation = '';
      _replaceCurrentNumber = true;
    });
  }

  String _formatNumber(double number) {
    if (number == number.truncateToDouble()) {
      return number.toInt().toString();
    }

    return number
        .toStringAsFixed(10)
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }

  void _clear() {
    setState(() {
      _output = '0';
      _currentNumber = '0';
      _previousNumber = '';
      _operation = '';
      _replaceCurrentNumber = false;
    });
  }

  Widget _buildButton(String text, {Color backgroundColor = Colors.blueGrey}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: SizedBox.expand(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              if (text == '+' || text == '-' || text == '*' || text == '/') {
                _operationPressed(text);
              } else if (text == '=') {
                _calculate();
              } else if (text == 'C') {
                _clear();
              } else {
                _numberPressed(text);
              }
            },
            child: Text(text, style: const TextStyle(fontSize: 22)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lanskoy Calc')),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(20),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.bottomRight,
                  child: Text(
                    _output,
                    key: const Key('calculator-display'),
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        _buildButton('7'),
                        _buildButton('8'),
                        _buildButton('9'),
                        _buildButton('/', backgroundColor: Colors.orange),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        _buildButton('4'),
                        _buildButton('5'),
                        _buildButton('6'),
                        _buildButton('*', backgroundColor: Colors.orange),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        _buildButton('1'),
                        _buildButton('2'),
                        _buildButton('3'),
                        _buildButton('-', backgroundColor: Colors.orange),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: <Widget>[
                        _buildButton('0'),
                        _buildButton('C', backgroundColor: Colors.red),
                        _buildButton('=', backgroundColor: Colors.black),
                        _buildButton('+', backgroundColor: Colors.orange),
                      ],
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
