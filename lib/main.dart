import 'dart:math';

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
  int contador = 0;

  void incrementar() {
    setState(() {
      if (contador < 10) {
        contador++;
      } else {
        mostrarSnackbar("O contador não pode ser maior que 10");
      }
    });
  }

  void decrementar() {
    setState(() {
      if (contador > 0) {
        contador--;
      } else {
        mostrarSnackbar("O contador não pode ser menor que 0");
      }
    });
  }

  void mostrarSnackbar(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem), duration: Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        floatingActionButton: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: decrementar,
              backgroundColor: Colors.red,
              child: Icon(Icons.remove),
            ),
            SizedBox(width: 10),
            FloatingActionButton(
              onPressed: incrementar,
              backgroundColor: Colors.green,
              child: Icon(Icons.add),
            ),
          ],
        ),
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Contador'),
              Text('Seja bem vindo!', style: TextStyle(fontSize: 10)),
            ],
          ),
          leadingWidth: 15,
          leading: Icon(Icons.account_circle_rounded),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
              child: Text(
                '$contador',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
