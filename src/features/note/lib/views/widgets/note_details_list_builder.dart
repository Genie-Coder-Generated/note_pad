import 'package:flutter/material.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/views/widgets/note_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class NoteDetailsListBuilder extends StatelessWidget {
  const NoteDetailsListBuilder({super.key, required this.notes});

  final List<NoteEntity> notes;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<NoteEntity>(
      child: Column(
        children: notes
            .map((NoteEntity note) => NoteDetailsListItem(note: note))
            .toList(),
      ),
    );
  }
}
