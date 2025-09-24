
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'calculation_page.dart';
import 'calculator.dart';


void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Perhitungan Sederhana"),
        ),
        body: Center(
          child: Column (
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=> CalculationPage())
                  );
                },
                child: Text("Pertambahan"),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text("Pengurangan"),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text("Perkalian"),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text("Pembagian"),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context)=> Calculator())
                  );
                },
                child: Text("Calculator Real"),
              ),
            ]
          )
        )
      );
  }
}