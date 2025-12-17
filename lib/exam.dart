import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FeedbackScreen(),
    );
  }
}

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  String name = 'Текст';
  bool isSent = false;

  final TextEditingController _controller = TextEditingController();

   void sendForm() {
    if (name.isEmpty) return;

    setState(() {
      isSent = true;
      _controller.clear();
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Обратная связь'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Напишите нам',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Введите ваше имя и нажмите кнопку отправки',
              style: TextStyle(color: Colors.blueGrey),
            ),
            const SizedBox(height: 25),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Ваше имя',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                name = value;
              },
            ),

            const SizedBox(height: 15),
            ElevatedButton(onPressed: sendForm, child: const Text('Отправить')),
            const SizedBox(height: 25),

            if (isSent)
              Text(
                'Отправлено, спасибо $name',
                style: const TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
