import 'package:flutter/material.dart';
import 'package:notepad_app/widgets/custom_textfield.dart';
import 'auth_service.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool loading = false;
  String errorMessage = '';

  void handleSignup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      loading = true;
      errorMessage = '';
    });

    String? result = await AuthService().signUp(
      _usernameController.text.trim(),
      _emailController.text.trim(),
      _passwordController.text.trim(),
      context,
    );

    setState(() => loading = false);
    if (result == null) {
      Navigator.pushReplacementNamed(context, '/verify-email');
    } else {
      setState(() => errorMessage = result);
    }
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                'S I G N   U P',
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                color: theme.colorScheme.background,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomTextField(
                          controller: _usernameController,
                          label: "Username",
                          validator: (val) => val == null || val.isEmpty
                              ? "Enter a username"
                              : null,
                        ),
                        SizedBox(height: 12),
                        CustomTextField(
                          controller: _emailController,
                          label: "Email",
                          inputType: TextInputType.emailAddress,
                          validator: (val) => val != null && val.contains('@')
                              ? null
                              : "Enter a valid email",
                        ),
                        SizedBox(height: 12),
                        CustomTextField(
                          controller: _passwordController,
                          label: "Password",
                          isPassword: true,
                          validator: (val) => val != null && val.length >= 6
                              ? null
                              : "Password must be at least 6 characters",
                        ),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: handleSignup,
                          child: loading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text("Sign Up"),
                        ),
                        if (errorMessage.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Text(
                              errorMessage,
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Already have an account?"),
                            TextButton(
                              onPressed: () => Navigator.pushReplacementNamed(
                                  context, '/login'),
                              child: Text(
                                "Log in",
                                style: TextStyle(
                                    color: theme.colorScheme.tertiary),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
