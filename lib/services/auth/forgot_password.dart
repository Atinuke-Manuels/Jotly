import 'package:flutter/material.dart';

import 'auth_service.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool loading = false;
  String message = '';

  void handleResetPassword() async {
    setState(() => loading = true);
    String? result = await AuthService().resetPassword(_emailController.text.trim());
    setState(() {
      loading = false;
      message = result ?? "Check your email for reset instructions";
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      // appBar: AppBar(title: Text("Reset Password")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('RESET PASSWORD', style: theme.textTheme.titleLarge?.copyWith(
                // color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),),
              const SizedBox(height: 40,),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                color: theme.colorScheme.background,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text("Enter your email to receive reset instructions."),
                      SizedBox(height: 12),
                      TextField(
                        controller: _emailController,
                        decoration:  InputDecoration(
                          labelText: "Email",
                          labelStyle: TextStyle(color: theme.colorScheme.onPrimaryFixed),
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        style:
                            TextStyle(color: theme.colorScheme.onPrimaryFixed),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: handleResetPassword,
                        child: loading ? CircularProgressIndicator(color: Colors.white) : Text("Reset Password"),
                      ),
                      if (message.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Text(message, style: TextStyle(color: Colors.green)),
                        ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Remember your password?"),
                          TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                            child: Text("Log in", style: TextStyle(color: Theme.of(context).colorScheme.tertiary)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}