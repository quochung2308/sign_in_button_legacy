import 'package:flutter/material.dart';
import 'package:sign_in_button/sign_in_button.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Sign In Button Example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SignInButton(button: Buttons.Google, onPressed: () {}),
              const SizedBox(height: 10),
              SignInButton(button: Buttons.Facebook, onPressed: () {}),
              const SizedBox(height: 10),
              SignInButton(button: Buttons.Apple, onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
