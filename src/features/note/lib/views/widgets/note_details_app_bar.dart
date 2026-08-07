import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:note/constants/note_txt_const.dart';

import 'note_details_app_bar_action_list.dart';

class NoteDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoteDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: NoteTxtConst.noteDetails,
      actions: noteDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
