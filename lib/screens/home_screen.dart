import 'dart:async';

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const routeName = "home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  StreamController<int> counterController = StreamController<int>.broadcast();

  int counter = 0;

  void increment() { 
    counter += 1;
    counterController.sink.add(counter);
  }

  @override
  void initState() {
    super.initState();
    counterController.sink.add(counter);

    counterController.stream.listen((count) {
      if(count > 10) {
        print("Count is greater than 10");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    print("page build");
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          increment();
        },
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StreamBuilder<int>(
              initialData: 0,
              stream: counterController.stream, 
              builder: (context, snapshot) {
                print("text build");
            
                return Text("${snapshot.data}", style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 100
                ),);
              }
            ),

            StreamBuilder<int>(
              initialData: 0,
              stream: counterController.stream, 
              builder: (context, snapshot) {
                print("text build");
            
                return Text("${snapshot.data}", style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 100
                ),);
              }
            ),
            StreamBuilder<int>(
              initialData: 0,
              stream: counterController.stream, 
              builder: (context, snapshot) {
                print("text build");
            
                return Text("${snapshot.data}", style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 100
                ),);
              }
            ),
            StreamBuilder<int>(
              initialData: 0,
              stream: counterController.stream, 
              builder: (context, snapshot) {
                print("text build");
            
                return Text("${snapshot.data}", style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 100
                ),);
              }
            ),
          ],
        ),
      ),
    );
  }
}