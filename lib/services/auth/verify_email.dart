import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VerifyEmailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      // appBar: AppBar(title: const Text("Verify Email"), centerTitle: true,automaticallyImplyLeading: false,),
      body: Center(
        child: Card(
          color: theme.colorScheme.background,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'VERIFY YOUR EMAIL',
                  style: theme.textTheme.titleLarge?.copyWith(
                    // color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                const Text("Please check your email to verify your account."),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    FirebaseAuth.instance.signOut();
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: Text("Already Verified? Login", style: TextStyle(
                          color: Theme.of(context).colorScheme.tertiary)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
