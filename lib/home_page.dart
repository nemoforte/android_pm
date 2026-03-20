import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Password App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Home Screen',
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            const Text(
              'Autofill działa tylko gdy system go wywoła',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/autofill');
              },
              child: const Text('Test Autofill Screen'),
            ),
          ],
        ),
      ),
    );
  }
}