import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int indice = 0;

  final paginas = [
    Center(child: Text("Módulo 1")),
    ModuloDois()
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: paginas[indice],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: indice,
          onTap: (i) {
            setState(() {
              indice = i;
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Módulo 1"),
            BottomNavigationBarItem(icon: Icon(Icons.layers), label: "Módulo 2"),
          ],
        ),
      ),
    );
  }
}

class ModuloDois extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Módulo 2"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Aba 1"),
              Tab(text: "Aba 2"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("Conteúdo da Aba 1")),
            Center(child: Text("Conteúdo da Aba 2")),
          ],
        ),
      ),
    );
  }
}