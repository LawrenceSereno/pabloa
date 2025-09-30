import 'package:flutter/material.dart';
import 'package:pabola/exper.dart'; 
import 'package:pabola/alert.dart'; // Import firstscreen

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: HomeScreen(), // This will be the starting screen
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // panganalan sa function or var is counter
  int counter = 0;

  // Function to increment the counter mau ni ang code sa fuction to count
  void incrementCounter() {
    setState(() {
      counter += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Widgets Demo'),
      ),
      body: Column(
        children: [
          // Expanded Widget: Takes up available space
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text(
                'Expanded widget',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),

          // Variable Widget: Text that changes based on a variable

          // Function Widget: Button to change text
          ElevatedButton(
            onPressed: incrementCounter,
            child: Text('Button Click:$counter'),
          ),

          // Another Expanded Widget
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.green,
              alignment: Alignment.center,
              child: Text(
                'Expanded widget',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),

          // Navigation Button: To navigate to Homepage
          ElevatedButton(
            onPressed: () {
              // Navigate to firstscreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyHomePage()), // Navigate to firstscreen
              );
            },
            child: Text('Go to alert Screen'),
          ),
          // Existing button
ElevatedButton(
  onPressed: () {
    // Navigate to firstscreen without showing alert
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FirstScreen()),
    );
  },
  child: Text('Go to parabola Screen'),
),

// NEW button that opens firstscreen AND auto-triggers alert


        ],
      ),
    );
  }
}
