import 'package:flutter/material.dart';

class messagepage extends StatelessWidget {
  const messagepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text("Community Tab", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: ListView(
        children: const [
          // communitypage(),
        ],
      ),
    );
  }
}
