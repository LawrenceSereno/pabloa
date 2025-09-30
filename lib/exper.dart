import 'package:flutter/material.dart';
import 'package:pabola/alert.dart'; // MyHomePage is here, but we only need the alert function

class FirstScreen extends StatelessWidget {
  final bool showAlert;

  const FirstScreen({super.key, this.showAlert = false}); // Add this constructor

  void _showAlertDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("SOMEONE JUST CLICK!!!!"),
          content: Text("Someone just clicked the alert button."),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  // Build Row Tabs
  buildRowTabs() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildIconTab(Icons.kitchen, 'PREP', '25 mins'),
          const SizedBox(width: 15),
          buildIconTab(Icons.timer, 'COOK', '1 hr'),
          const SizedBox(width: 15),
          buildIconTab(Icons.kitchen, 'FEEDS', '4-6'),
        ],
      );

  Widget buildIconTab(IconData icon, String label, String time) {
    return Column(
      children: [
        Icon(icon, size: 30),
        const SizedBox(height: 5),
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(time),
      ],
    );
  }

  final String description =
      'Pavlova is a meringue-based dessert named after the Russian ballerina '
      'Annua Pavlova. Pavlova features a crisp crust and soft, light inside, '
      'topped with fruit and whipped cream.';

  buildColumn() => Column(
        children: [
          Image.asset("assets/pabloa.jpg"),
          const SizedBox(height: 10),
          const Text(
            'Strawberry Pavlova',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            margin: const EdgeInsets.all(15),
            child: Text(
              description,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 19),
            ),
          ),
          const SizedBox(height: 10),
          // Add Star Rating here
          buildStarRating(),
        ],
      );

  Widget buildStarRating() {
    int rating = 4; // Example rating (4 out of 5 stars)
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 30,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Show the alert only if showAlert is true
    if (showAlert) {
      // Use addPostFrameCallback to show dialog after build
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showAlertDialog(context);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
      ),
      body: SingleChildScrollView(  // Wrap the entire body with SingleChildScrollView to handle overflow
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            buildRowTabs(),
            const SizedBox(height: 20),
            buildColumn(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyHomePage()),
                );
              },
              child: Text('Go to Alert Screen'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go Back to Home Screen'),
            ),
          ],
        ),
      ),
    );
  }
}
