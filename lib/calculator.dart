
import 'package:flutter/material.dart';


class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

  String output = "0";
  double num1 = 0;
  String operand = "";

  void _buttonPressed(String buttonText) {
    if (buttonText == "C") {
      setState((){
        output = "0";
      });
    } else if (buttonText == "-" || buttonText == "+" || buttonText == "x" || buttonText == "/") {
      num1 = double.parse(output);
      operand = buttonText;
      setState((){
        output = "0";
      });
    } else if (buttonText == "=") {
      double num2 = double.parse(output);
      double result = 0;

      if (operand == "+") {
        result = num1 + num2;
      } else if (operand == "-") {
        result = num1 - num2;
      } else if (operand == "x") {
        result = num1 * num2;
      } else if (operand == "/") {
        result = num1 / num2;
      }
      setState((){
        output = result.toString();
        num1 = 0;
        operand = "";
      });
    } else {

      setState((){
        if (output == "0") {
          output = buttonText;
        } else {
          output += buttonText;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator"),
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(
              vertical: 24,
              horizontal: 12
            ),
            child: Text(output, style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold
            )),
          ),

          const Expanded(
            child: Divider()
          ),

Row(
            children: [
              CalcButton(text: '7', onPressed: _buttonPressed),
              CalcButton(text: '8', onPressed: _buttonPressed),
              CalcButton(text: '9', onPressed: _buttonPressed),
              CalcButton(text: '/', onPressed: _buttonPressed),
            ],
          ),
          // Baris 2
          Row(
            children: [
              CalcButton(text: '4', onPressed: _buttonPressed),
              CalcButton(text: '5', onPressed: _buttonPressed),
              CalcButton(text: '6', onPressed: _buttonPressed),
              CalcButton(text: 'x', onPressed: _buttonPressed),
            ],
          ),
          // Baris 3
          Row(
            children: [
              CalcButton(text: '1', onPressed: _buttonPressed),
              CalcButton(text: '2', onPressed: _buttonPressed),
              CalcButton(text: '3', onPressed: _buttonPressed),
              CalcButton(text: '-', onPressed: _buttonPressed),
            ],
          ),
          // Baris 4
          Row(
            children: [
              CalcButton(text: 'C', onPressed: _buttonPressed),
              CalcButton(text: '0', onPressed: _buttonPressed),
              CalcButton(text: '=', onPressed: _buttonPressed),
              CalcButton(text: '+', onPressed: _buttonPressed),
            ],
          ),
        ]
      ),
    );
  }
}

class CalcButton extends StatelessWidget {
  final String text;
  final Function onPressed;
  const CalcButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Expanded (
      child: Container (
        margin: EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed:() => onPressed(text),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(24),
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            ),
          )
        )
      )
    );
  }
}