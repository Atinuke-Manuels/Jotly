import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final bool isPassword;
  final TextInputType inputType;
  final String? Function(String?)? validator;

  CustomTextField({
    required this.controller,
    required this.label,
    this.isPassword = false,
    this.inputType = TextInputType.text,
    this.validator,
  });

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      controller: widget.controller,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(color: theme.colorScheme.onPrimaryFixed),
        border: OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                  color: Colors.grey.shade500,
                ),
                onPressed: () {
                  setState(() => _obscurePassword = !_obscurePassword);
                },
              )
            : null,
      ),
      obscureText: widget.isPassword && _obscurePassword,
      keyboardType: widget.inputType,
      validator: widget.validator,
      style: TextStyle(color: theme.colorScheme.onPrimaryFixed),
    );
  }
}
