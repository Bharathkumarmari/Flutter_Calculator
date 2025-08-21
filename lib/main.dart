import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String inputvalue = "";
  String calculatedvalue = "";
  String operator = "";
  bool operatorPressed = false;

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            // Display
            Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: Text(
                inputvalue,
                style: const TextStyle(color: Colors.white, fontSize: 50),
              ),
            ),

            // Buttons
            Column(
              children: [
                Row(
                  children: [
                    calcbutton("7", Colors.white38, size),
                    calcbutton("8", Colors.white38, size),
                    calcbutton("9", Colors.white38, size),
                    calcbutton("/", Colors.orange, size),
                  ],
                ),
                Row(
                  children: [
                    calcbutton("4", Colors.white38, size),
                    calcbutton("5", Colors.white38, size),
                    calcbutton("6", Colors.white38, size),
                    calcbutton("*", Colors.orange, size),
                  ],
                ),
                Row(
                  children: [
                    calcbutton("1", Colors.white38, size),
                    calcbutton("2", Colors.white38, size),
                    calcbutton("3", Colors.white38, size),
                    calcbutton("-", Colors.orange, size),
                  ],
                ),
                Row(
                  children: [
                    calcbutton("0", Colors.white38, size),
                    calcbutton(".", Colors.white38, size),
                    calcbutton("=", Colors.white38, size),
                    calcbutton("+", Colors.orange, size),
                  ],
                ),
                Row(children: [calcbutton("Clear", Colors.red, size)]),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Button widget
  Widget calcbutton(String text, Color bgcolor, double size) {
    return InkWell(
      onTap: () {
        setState(() {
          if (text == "Clear") {
            inputvalue = "";
            calculatedvalue = "";
            operator = "";
            operatorPressed = false;
          } else if (text == "+" || text == "-" || text == "*" || text == "/") {
            if (inputvalue.isNotEmpty && !operatorPressed) {
              calculatedvalue = inputvalue;
              operator = text;
              inputvalue += text; // Show operator on screen
              operatorPressed = true;
            }
          } else if (text == "=") {
            if (operatorPressed) {
              final parts = inputvalue.split(operator);
              if (parts.length == 2) {
                try {
                  double num1 = double.parse(parts[0]);
                  double num2 = double.parse(parts[1]);
                  double result = 0;

                  if (operator == "+") {
                    result = num1 + num2;
                  } else if (operator == "-")
                    result = num1 - num2;
                  else if (operator == "*")
                    result = num1 * num2;
                  else if (operator == "/")
                    result = num2 != 0 ? num1 / num2 : double.infinity;

                  inputvalue = result % 1 == 0
                      ? result.toInt().toString()
                      : result.toString(); // ✅ cleaner output
                  calculatedvalue = "";
                  operator = "";
                  operatorPressed = false;
                } catch (e) {
                  inputvalue = "Error";
                }
              }
            }
          } else {
            inputvalue += text;
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(100),
        ),
        margin: const EdgeInsets.all(10),
        height: size,
        width: size,
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 30),
        ),
      ),
    );
  }
}
