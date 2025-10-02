import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false, // removes the debug banner
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = ""; // Text currently shown on screen
  String result = ""; // Result after calculation

  // Adds a pressed button's value to the display string
  void buttonPressed(String value) {
    setState(() {
      display += value;
    });
  }

  // Handles calculation logic (supports two operands & one operator)
  void calculate() {
    try {
      // Split by operator (+, -, *, /)
      final parts = display.split(RegExp(r'([+\-*/])'));

      if (parts.length == 2) {
        double num1 = double.parse(parts[0]); // first number
        double num2 = double.parse(parts[1]); // second number

        // Extract operator (the non-numeric character)
        String op = display.replaceAll(RegExp(r'[0-9.]'), '');

        switch (op) {
          case '+':
            result = (num1 + num2).toString();
            break;
          case '-':
            result = (num1 - num2).toString();
            break;
          case '*':
            result = (num1 * num2).toString();
            break;
          case '/':
            result = num2 != 0
                ? (num1 / num2).toString()
                : "Error"; // divide by zero check
            break;
        }
      }
    } catch (e) {
      result = "Error"; // catch invalid input
    }

    // Update display with result
    setState(() {
      display = result;
    });
  }

  // Clears everything
  void clear() {
    setState(() {
      display = "";
      result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator App")),
      body: Column(
        children: [
          // Display area
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(display, style: const TextStyle(fontSize: 36)),
            ),
          ),

          // Button rows
          Row(children: [button("7"), button("8"), button("9"), button("/")]),
          Row(children: [button("4"), button("5"), button("6"), button("*")]),
          Row(children: [button("1"), button("2"), button("3"), button("-")]),
          Row(
            children: [
              button("0"),
              button("C", isClear: true), // Clear button
              button("="), // Equals button
              button("+"),
            ],
          ),
        ],
      ),
    );
  }

  // Reusable button widget
  Widget button(String text, {bool isClear = false}) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          if (text == "=") {
            calculate(); // run calculation
          } else if (isClear) {
            clear(); // reset calculator
          } else {
            buttonPressed(text); // add text to display
          }
        },
        child: Text(text, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
