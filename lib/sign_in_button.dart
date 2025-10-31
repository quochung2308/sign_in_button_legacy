library sign_in_button;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum Buttons { Google, Facebook, Apple, Twitter, Github }

class SignInButton extends StatelessWidget {
  final Buttons button;
  final VoidCallback onPressed;
  final String text;

  const SignInButton({
    Key? key,
    required this.button,
    required this.onPressed,
    this.text = '',
  }) : super(key: key);

  IconData _iconForButton() {
    switch (button) {
      case Buttons.Google:
        return FontAwesomeIcons.google;
      case Buttons.Facebook:
        return FontAwesomeIcons.facebook;
      case Buttons.Apple:
        return FontAwesomeIcons.apple;
      case Buttons.Twitter:
        return FontAwesomeIcons.twitter;
      case Buttons.Github:
        return FontAwesomeIcons.github;
    }
  }

  Color _colorForButton() {
    switch (button) {
      case Buttons.Google:
        return Colors.redAccent;
      case Buttons.Facebook:
        return Colors.blueAccent;
      case Buttons.Apple:
        return Colors.black;
      case Buttons.Twitter:
        return Colors.lightBlue;
      case Buttons.Github:
        return Colors.black87;
    }
  }

  String _textForButton() {
    if (text.isNotEmpty) return text;
    switch (button) {
      case Buttons.Google:
        return 'Sign in with Google';
      case Buttons.Facebook:
        return 'Sign in with Facebook';
      case Buttons.Apple:
        return 'Sign in with Apple';
      case Buttons.Twitter:
        return 'Sign in with Twitter';
      case Buttons.Github:
        return 'Sign in with GitHub';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: _colorForButton(),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
      icon: FaIcon(_iconForButton(), size: 18),
      label: Text(_textForButton()),
    );
  }
}
