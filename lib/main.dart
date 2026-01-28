import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Labs Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Login Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // LAB 2: Controllers added to read user input from TextFields
  late TextEditingController loginController;
  late TextEditingController passwordController;

  // LAB 2: Image source variable (starts with question mark)
  String imageSource = "images/question.jpg";

  // LAB 2: Semantic label for screen readers
  String imageLabel =
      "Question mark image. Enter the password and press Login.";

  @override
  void initState() {
    super.initState();

    // LAB 2: Initialize controllers
    loginController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    // LAB 2: Dispose controllers to avoid memory leaks
    loginController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // LAB 2: Function called when Login button is pressed
  void handleLogin() {
    // LAB 2: Read the string typed in the password field
    final String password = passwordController.text;

    // LAB 2: Use setState so UI updates when image changes
    setState(() {
      if (password == "ASDF") {
        imageSource = "images/bulb.jpg"; // LAB 2: Correct password
        imageLabel = "Correct password. Light bulb image shown.";
      } else {
        imageSource = "images/stop.jpg"; // LAB 2: Incorrect password
        imageLabel = "Incorrect password. Stop sign image shown.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // LAB 2: Login name TextField
            TextField(
              controller: loginController,
              decoration: const InputDecoration(
                labelText: "Login name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // LAB 2: Password TextField with hidden input
            TextField(
              controller: passwordController,
              obscureText: true, // LAB 2: obscureText requirement
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            // LAB 2: ElevatedButton to trigger login logic
            ElevatedButton(
              onPressed: handleLogin,
              child: const Text("Login"),
            ),
            const SizedBox(height: 16),

            // LAB 2: Image wrapped in Semantics for accessibility
            Center(
              child: Semantics(
                label: imageLabel, // LAB 2: Screen reader description
                child: Image.asset(
                  imageSource, // LAB 2: Image changes dynamically
                  width: 300, // LAB 2: Required size
                  height: 300,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
