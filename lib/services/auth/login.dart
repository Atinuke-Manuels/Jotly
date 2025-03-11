import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _storage = FlutterSecureStorage();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool loading = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  Future<void> _loadUsername() async {
    String? storedUsername = await _storage.read(key: "username");
    if (storedUsername != null) {
      setState(() {
        _usernameController.text = storedUsername;
      });
    }
  }

  void handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    String? result = await AuthService().signIn(
      context,
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    setState(() => loading = false);

    if (result == null) {
      await _storage.write(key: "username", value: _usernameController.text.trim());
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() => errorMessage = result);
    }
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      // appBar: AppBar(title: const Text("Login"), automaticallyImplyLeading: false, centerTitle: true,),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            color: theme.colorScheme.background,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text('L O G I N', style: theme.textTheme.titleLarge?.copyWith(
                    // color: theme.colorScheme.tertiary,
                    fontWeight: FontWeight.bold,
                  ),),
                  const SizedBox(height: 40,),
                  Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _usernameController,
                          decoration: InputDecoration(
                            labelText: "Username",
                            labelStyle: TextStyle(
                                color: theme.colorScheme.onPrimaryFixed),
                            border: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          validator: (val) => val == null || val.isEmpty ? "Enter your username" : null,
                          style: TextStyle(
                              color: theme.colorScheme.onPrimaryFixed),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            labelText: "Password",
                            labelStyle: TextStyle(
                                color: theme.colorScheme.onPrimaryFixed),
                            border: OutlineInputBorder(),
                            filled: true,
                            fillColor: Colors.white,
                            suffixIcon: IconButton(
                              icon: Icon(_obscurePassword ? Icons.visibility : Icons.visibility_off, color: Colors.grey.shade500,),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          obscureText: _obscurePassword,
                          validator: (val) => val != null && val.length >= 6 ? null : "Password must be at least 6 characters",
                          style: TextStyle(
                              color: theme.colorScheme.onPrimaryFixed),
                        ),
                        SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => Navigator.pushNamed(context, '/forgot-password'),
                            child: Text("Forgot Password?", style: TextStyle(color: Theme.of(context).colorScheme.tertiary)),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: handleLogin,
                          child: loading ? const CircularProgressIndicator(color: Colors.white) : Text("Login"),
                        ),
                        if (errorMessage.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Text(errorMessage, style: TextStyle(color: Colors.red)),
                          ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account?"),
                            TextButton(
                              onPressed: () => Navigator.pushReplacementNamed(context, '/signup'),
                              child: Text("Sign Up", style: TextStyle(color: Theme.of(context).colorScheme.tertiary)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


