import 'package:flutter/material.dart';

class PageScreen extends StatefulWidget {
  const PageScreen({super.key});

  @override
  State<PageScreen> createState() => _PageScreenState();
}

class _PageScreenState extends State<PageScreen> {
  String _displayValue = '0';
  String _expression = '';
  String _currentInput = '';
  String _currentOperator = '';
  int _firstNumber = 0;
  String _expressionHistory = '';

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _displayValue = '0';
      _currentInput = '';
      _currentOperator = '';
      _firstNumber = 0;
      _expression = '';
      _expressionHistory = '';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Calculator reset!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        title: RichText(
          text: const TextSpan(
            text: 'Basic Calculator',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height - kToolbarHeight,
            child: _calculatorScreen(),
          ),
        ),
      ),
    );
  }

  Widget _calculatorScreen() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: const Color(0xFF1A1A2E),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            _expression,
            style: const TextStyle(color: Colors.white54, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            _displayValue,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: Colors.white54, thickness: 1),
          ),
          _calculatorButtons(),
        ],
      ),
    );
  }

  Widget _calculatorButtons() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _calculatorButton('AC', Colors.redAccent)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('+/-', Colors.orangeAccent)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('%', Colors.orangeAccent)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('÷', Colors.orangeAccent)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: _calculatorButton('7', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('8', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('9', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('×', Colors.orangeAccent)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: _calculatorButton('4', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('5', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('6', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('-', Colors.orangeAccent)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(child: _calculatorButton('1', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('2', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('3', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(child: _calculatorButton('+', Colors.orangeAccent)),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(flex: 2, child: _calculatorButton('0', Colors.white54)),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: _calculatorButton('=', Colors.orangeAccent),
            ),
          ],
        ),
      ],
    );
  }

  Widget _calculatorButton(String text, Color color) {
    return ElevatedButton(
      onPressed: () => _onButtonPressed(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: const LinearBorder(),
        padding: const EdgeInsets.all(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 20, color: Colors.white),
      ),
    );
  }

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        _displayValue = '0';
        _currentInput = '';
        _currentOperator = '';
        _firstNumber = 0;
        _expression = '';
      } else if (value == '+/-') {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Not Implemented'),
              content: const Text(
                'The +/- functionality is not implemented yet.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('OK'),
                ),
              ],
            );
          },
        );
      } else if (value == '%') {
        if (_currentInput.isNotEmpty) {
          int val = int.parse(_currentInput) ~/ 100;
          _currentInput = val.toString();
          _displayValue = _displayValue.replaceFirst(
            RegExp(r'\d+$'),
            _currentInput,
          );
        }
      } else if (['+', '-', '×', '÷'].contains(value)) {
        if (_currentInput.isNotEmpty) {
          int secondNumber = int.parse(_currentInput);
          if (_currentOperator.isEmpty) {
            _firstNumber = secondNumber;
          } else {
            switch (_currentOperator) {
              case '+':
                _firstNumber += secondNumber;

                break;
              case '-':
                _firstNumber -= secondNumber;
                break;
              case '×':
                _firstNumber *= secondNumber;
                break;
              case '÷':
                if (secondNumber == 0) {
                  _displayValue = 'Error';
                  return;
                }
                _firstNumber ~/= secondNumber;
                break;
            }
          }

          _currentOperator = value;

          _displayValue += ' $value ';
          _currentInput = '';
          _expressionHistory = _displayValue;
        }
      } else if (value == '=') {
        if (_currentInput.isNotEmpty && _currentOperator.isNotEmpty) {
          int secondNumber = int.parse(_currentInput);
          int result = _firstNumber;

          switch (_currentOperator) {
            case '+':
              _firstNumber += secondNumber;
              break;
            case '-':
              _firstNumber -= secondNumber;
              break;
            case '×':
              _firstNumber *= secondNumber;
              break;
            case '÷':
              if (secondNumber == 0) {
                _displayValue = 'Error';
                return;
              }
              _firstNumber ~/= secondNumber;
              break;
          }

          _displayValue = _firstNumber.toString();

          _currentInput = _firstNumber.toString();
          _currentOperator = '';
          _expression = _expressionHistory + secondNumber.toString();
        }
      } else {
        if (_displayValue == '0') {
          _displayValue = value;
          _currentInput = value;
        } else {
          _displayValue += value;
          _currentInput += value;
        }
      }
    });
  }
}
