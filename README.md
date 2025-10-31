# Sign In Button Legacy

A simple, Flutter 2.0.6-compatible package providing branded sign-in buttons (Google, Facebook, Apple, etc.).

## Example

```dart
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
          child: SignInButton(
            button: Buttons.Google,
            onPressed: () => print('Google sign-in pressed'),
          ),
        ),
      ),
    );
  }
}
```
