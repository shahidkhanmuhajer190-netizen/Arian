import 'package:flutter/material.dart';

void main() => runApp(const ArianApp());

class ArianApp extends StatelessWidget {
  const ArianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'آرین',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('آرین')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.chat, size: 80, color: Colors.teal),
            const SizedBox(height: 24),
            const Text('د تلیفون شمېره ولیکئ',
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            const TextField(
              keyboardType: TextInputType.phone,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: '+93 7XX XXX XXX',
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('ژر به فعال شي')),
                );
              },
              child: const Text('دوام'),
            ),
          ],
        ),
      ),
    );
  }
}
