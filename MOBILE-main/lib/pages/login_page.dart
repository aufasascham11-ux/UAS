import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  final String correctUser = 'admin';
  final String correctPass = '12345';
  String errorMsg = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            color: const Color(0xFFFFEEF5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('assets/images/apoteker.jpg'),
                  ),
                  const SizedBox(height: 15),
                  const Text('Login Apotek', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),

                  TextField(
                    controller: usernameCtrl,
                    decoration: const InputDecoration(labelText: 'Username'),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: passwordCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password'),
                  ),

                  if (errorMsg.isNotEmpty)
                    Text(errorMsg, style: const TextStyle(color: Colors.red)),

                  const SizedBox(height: 20),

                  ElevatedButton(
  onPressed: () {
    if (usernameCtrl.text == correctUser &&
        passwordCtrl.text == correctPass) {
      Navigator.pushReplacementNamed(context, '/main'); // baru masuk MainPage
    } else {
      setState(() {
        errorMsg = 'Username atau Password salah!';
      });
    }
  },
  child: const Text('LOGIN'),
)

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
