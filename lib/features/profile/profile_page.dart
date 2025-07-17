import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String userId;

  const ProfilePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile $userId")),
      body: Center(child: Text("Welcome to profile of user $userId")),
    );
  }
}
