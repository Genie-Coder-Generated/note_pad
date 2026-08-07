import 'package:flutter/material.dart';

import 'package:note/views/screens/note_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(
    //     title: const Text('Home'),
    //   ),
    //   drawer: const AppDrawer(),
    //   body: const Center(
    //     child: Text('Welcome to our Home Screen'),
    //   ),
    // );

    return const NoteScreen();
  }
}
