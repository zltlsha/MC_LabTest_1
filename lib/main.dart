import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab Test 1',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Screen1(),
    );
  }
}


class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Navigation Widget: App Bar
      appBar: AppBar(
        title: const Text('Screen1'),
        actions: const [],
      ),
      
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.fiber_manual_record, size: 16), 
                SizedBox(width: 10),
                Text(
                  'Lab Test 1',
                  style: TextStyle(fontSize: 24),
                ),
              ],
            ),
          ],
        ),
      ),

      
      floatingActionButton: FloatingActionButton(
        
        child: const Icon(Icons.arrow_forward), 
        onPressed: () {
          
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Screen2()),
          );
        },
      ),
    );
  }
}


class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen2'),
        
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            
            Icon(Icons.design_services, size: 40, color: Colors.orangeAccent),
            SizedBox(width: 10),
            Text(
              'Screen 2',
              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.home),
        onPressed: () {
          
          Navigator.pop(context);
        },
      ),
    );
  }
}