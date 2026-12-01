import 'package:flutter/material.dart';
import '../widgets/auth_header.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});
  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool hidePass = true, hideConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(children: [
                const AuthHeader(
                    title: 'Create Account',
                    subtitle: 'Sign up to start booking your stay'),
                const TextField(
                    decoration: InputDecoration(
                        hintText: 'Full name',
                        prefixIcon: Icon(Icons.person_outline))),
                const SizedBox(height: 14),
                const TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                        hintText: 'Email address',
                        prefixIcon: Icon(Icons.email_outlined))),
                const SizedBox(height: 14),
                TextField(
                  obscureText: hidePass,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                          hidePass ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => hidePass = !hidePass),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  obscureText: hideConfirm,
                  decoration: InputDecoration(
                    hintText: 'Confirm password',
                    prefixIcon: const Icon(Icons.lock_reset),
                    suffixIcon: IconButton(
                      icon: Icon(hideConfirm
                          ? Icons.visibility_off
                          : Icons.visibility),
                      onPressed: () =>
                          setState(() => hideConfirm = !hideConfirm),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => const LoginPage())),
                  child: const Text('Sign Up',
                      style: TextStyle(fontSize: 16)),
                ),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const LoginPage())),
                    child: const Text('Login'),
                  ),
                ]),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
