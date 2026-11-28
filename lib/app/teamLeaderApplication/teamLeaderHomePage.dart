import 'package:flutter/material.dart';

class Teamleaderhomepage extends StatefulWidget {
  const Teamleaderhomepage({super.key});

  @override
  State<Teamleaderhomepage> createState() => _TeamleaderhomepageState();
}

class _TeamleaderhomepageState extends State<Teamleaderhomepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("team-leader-view"),
      ),
    );
  }
}
