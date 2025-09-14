import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _auth = AuthService();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();

  bool loading = false;

  void _login() async {
    setState(() => loading = true);
    try {
      await _auth.signInWithEmail(_emailCtl.text.trim(), _passCtl.text.trim());
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login failed: \$e')));
    } finally {
      setState(() => loading = false);
    }
  }

  void _google() async {
    setState(() => loading = true);
    try {
      await _auth.signInWithGoogle();
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Google sign-in failed')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PurpleChat - Login')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _emailCtl, decoration: InputDecoration(labelText: 'Email')),
            TextField(controller: _passCtl, decoration: InputDecoration(labelText: 'Password'), obscureText: true),
            SizedBox(height: 16),
            ElevatedButton(onPressed: _login, child: loading ? CircularProgressIndicator() : Text('Login')),
            SizedBox(height: 8),
            ElevatedButton(onPressed: _google, child: Text('Sign in with Google')),
          ],
        ),
      ),
    );
  }
}
