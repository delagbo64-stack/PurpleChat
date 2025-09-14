import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Column(
        children: [
          ListTile(leading: CircleAvatar(child: Icon(Icons.person)), title: Text(user?.email ?? 'Unknown')),
          ElevatedButton(onPressed: () => _auth.signOut().then((_) => Navigator.pop(context)), child: Text('Sign Out'))
        ],
      ),
    );
  }
}
