import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.orange,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = "0";

  void _appendValue(String value) {
    setState(() {
      if (_display == "0" && value != ".") {
        _display = value;
      } else {
        _display += value;
      }
    });
  }

  void _clear() {
    setState(() {
      _display = "0";
    });
  }

  void _backspace() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = "0";
      }
    });
  }

  void _calculate() {
    try {
      String finalExpression = _display.replaceAll('×', '*').replaceAll('÷', '/');
      double result = double.parse(
        (Function.apply(
          (String exp) => _evaluateExpression(exp),
          [finalExpression],
        )).toString(),
      );
      setState(() {
        _display = result.toString();
      });
    } catch (e) {
      setState(() {
        _display = "Error";
      });
    }
  }

  double _evaluateExpression(String exp) {
    // This is a very basic parser using Dart's built-in features
    try {
      return double.parse(
        exp.splitMapJoin(RegExp(r'[+\-*/]'), onMatch: (m) => ' ${m.group(0)} ', onNonMatch: (n) => n)
      ); // You can replace with a math parser library
    } catch (e) {
      throw Exception("Invalid expression");
    }
  }

  Widget _buildButton(String text, {Color color = Colors.grey}) {
    return ElevatedButton(
      onPressed: () {
        if (text == "C") {
          _clear();
        } else if (text == "⌫") {
          _backspace();
        } else if (text == "=") {
          _calculate();
        } else {
          _appendValue(text);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.all(20),
        shape: CircleBorder(),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 24, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculator")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            child: Text(
              _display,
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
          ),
          Divider(color: Colors.white),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton("C", color: Colors.red),
                    _buildButton("⌫", color: Colors.orange),
                    _buildButton("%", color: Colors.orange),
                    _buildButton("÷", color: Colors.orange),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton("7"),
                    _buildButton("8"),
                    _buildButton("9"),
                    _buildButton("×", color: Colors.orange),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton("4"),
                    _buildButton("5"),
                    _buildButton("6"),
                    _buildButton("-", color: Colors.orange),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton("1"),
                    _buildButton("2"),
                    _buildButton("3"),
                    _buildButton("+", color: Colors.orange),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildButton("0"),
                    _buildButton("."),
                    _buildButton("=", color: Colors.green),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}