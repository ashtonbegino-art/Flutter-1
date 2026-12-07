import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';
  String operand = '';
  double? firstNum;

  void onNumber(String n) {
    setState(() {
      if (display == '0' || display == 'Error') {
        display = n;
      } else {
        display += n;
      }
    });
  }

  void onDecimal() {
    setState(() {
      if (!display.contains('.')) {
        display += '.';
      }
    });
  }

  bool calculate(double second) {
    if (firstNum == null || operand.isEmpty) return false;
    double result;
    switch (operand) {
      case '+':
        result = firstNum! + second;
        break;
      case '-':
        result = firstNum! - second;
        break;
      case '×':
        result = firstNum! * second;
        break;
      case '÷':
        if (second == 0) {
          display = 'Error';
          operand = '';
          firstNum = null;
          return false;
        }
        result = firstNum! / second;
        break;
      default:
        return false;
    }
    display = result == result.roundToDouble()
        ? result.toInt().toString()
        : result.toString();
    return true;
  }

  void onOperator(String op) {
    setState(() {
      double? second = double.tryParse(display);
      if (firstNum != null && operand.isNotEmpty && second != null) {
        if (calculate(second)) {
          firstNum = double.tryParse(display);
        }
      } else {
        firstNum = second;
      }
      operand = op;
      display = '0';
    });
  }

  void onEquals() {
    setState(() {
      double? second = double.tryParse(display);
      if (second != null) calculate(second);
      operand = '';
      firstNum = null;
    });
  }

  void onClear() {
    setState(() {
      display = '0';
      operand = '';
      firstNum = null;
    });
  }

  void onBackspace() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  Widget buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[800],
            padding: const EdgeInsets.symmetric(vertical: 20),
          ),
          onPressed: () {
            if (text == 'C') {
              onClear();
            } else if (text == '⌫') {
              onBackspace();
            } else if (text == '=') {
              onEquals();
            } else if ('+-×÷'.contains(text)) {
              onOperator(text);
            } else if (text == '.') {
              onDecimal();
            } else {
              onNumber(text);
            }
          },
          child: Text(text, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(display, style: const TextStyle(fontSize: 48)),
            ),
          ),
          Column(
            children: [
              Row(children: [buildButton('7'), buildButton('8'), buildButton('9'), buildButton('÷', color: Colors.orange)]),
              Row(children: [buildButton('4'), buildButton('5'), buildButton('6'), buildButton('×', color: Colors.orange)]),
              Row(children: [buildButton('1'), buildButton('2'), buildButton('3'), buildButton('-', color: Colors.orange)]),
              Row(children: [buildButton('.'), buildButton('0'), buildButton('⌫'), buildButton('+', color: Colors.orange)]),
              Row(children: [buildButton('C', color: Colors.red), buildButton('=', color: Colors.green)]),
            ],
          ),
        ],
      ),
    );
  }
}