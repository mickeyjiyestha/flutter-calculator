
import 'package:flutter/material.dart';


class CalculationPage extends StatefulWidget {
  const CalculationPage({super.key});

  @override
  State<CalculationPage> createState() => _CalculationPageState();
}

class _CalculationPageState extends State<CalculationPage> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _hasilhitung = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(
        title: Text("Halaman Perhitungan"),
      ),
      body: Padding (
        padding: const EdgeInsets.all(16.0),
        child: Column (
          children: [
            TextField(
              controller: _controller1,
              decoration: InputDecoration(
                labelText: "Angka Pertama",
              )
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller2,
              decoration: InputDecoration(
                labelText: "Angka Kedua",
              )
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                final double num1 = double.parse(_controller1.text);
                final double num2 = double.parse(_controller2.text);
                final double result = num1 + num2;
                setState((){
                  _hasilhitung = result.toString();
                });
              },
              child: Text("Hitung")
            ),
            const SizedBox(height: 32),
            Text(
              "Hasil: $_hasilhitung",
              style: TextStyle(fontSize: 24),
            )
          ]
        )
      )
    );
  }
}