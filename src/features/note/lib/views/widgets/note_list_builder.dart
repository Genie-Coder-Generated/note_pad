import 'package:flutter/material.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:note/views/widgets/note_list_item.dart';

class NoteListBuilder extends StatelessWidget {
  const NoteListBuilder({super.key, required this.notes});

  final List<NoteEntity> notes;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<NoteEntity>(
      listData: notes,
      child: (NoteEntity note) => NoteListItem(note: note),
    );
  }
}
