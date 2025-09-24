import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: RocketController(),
    );
  }
}

class RocketController extends StatefulWidget {
  @override
  _RocketControllerState createState() => _RocketControllerState();
}

class _RocketControllerState extends State<RocketController> {
  int _counter = 0;

  // Function to determine color of text
  Color _getCounterColor() {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.orange; // between 1 and 50
  }

  // Function to handle liftoff
  void _checkLiftoff() {
    if (_counter >= 100) {
      setState(() {
        _counter = 100; // prevent going beyond 100
      });
      // Show popup
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("🚀 LIFTOFF!"),
          content: const Text(
              "Congratulations, Cadet! The rocket has successfully launched."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Counter Display
          Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Text(
                _counter == 100 ? "LIFTOFF!" : '$_counter',
                style: TextStyle(
                  fontSize: 50.0,
                  fontWeight: FontWeight.bold,
                  color: _counter == 100 ? Colors.blueAccent : _getCounterColor(),
                ),
              ),
            ),
          ),

          // Slider Control
          Slider(
            min: 0,
            max: 100,
            divisions: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
              _checkLiftoff();
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          const SizedBox(height: 20),

          // Button Row 1: Ignite, Decrement, Reset
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter < 100) _counter++;
                  });
                  _checkLiftoff();
                },
                child: const Text("Ignite +1"),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_counter > 0) _counter--;
                  });
                },
                child: const Text("Decrement -1"),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _counter = 0;
                  });
                },
                child: const Text("Reset"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}