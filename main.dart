import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hides the debug banner
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
   bool isOn = false; // For the Switch
  bool isChecked = false; // For the Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Switch and Checkbox Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centers children vertically
          crossAxisAlignment: CrossAxisAlignment.center, // Centers children horizontally
          children: [
            Switch(
              value: isOn, 
              onChanged: (val) {
                setState(() {
                  isOn = val;
                });
              },
            ),
            Text(
              isOn ? 'Switch is ON' : 'Switch is OFF',
              style: TextStyle(fontSize: 20),
            ),
            Checkbox(
              value: isChecked, 
              onChanged: (val) {
                setState(() {
                  isChecked = val!;
                });
              },
            ),
            Text(
              isChecked ? 'Checkbox is checked' : 'Checkbox is unchecked',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
