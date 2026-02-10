import 'package:flutter/material.dart';

class DialogButtons extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  // The 'key' parameter is passed to the super constructor.
 const DialogButtons({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      // Uses the current app's primary color for the button background
      color: Theme.of(context).primaryColor,
      child: Text(text),
    );
  }
}
