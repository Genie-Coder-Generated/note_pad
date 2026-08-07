import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:note/views/widgets/create_note_float_btn.dart';

import 'package:note/views/widgets/note_app_bar.dart';

import 'package:drawer/drawer.dart';

import 'package:note/views/widgets/note_list_loader.dart';

class NoteScreen extends StatelessWidget {
  const NoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NoteAppBar(),
      drawer: const AppDrawer(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const NoteListLoader(),
      ),
      floatingActionButton: const CreateNoteFloatBtn(),
    );
  }
}
