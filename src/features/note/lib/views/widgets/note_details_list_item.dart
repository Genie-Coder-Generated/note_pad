import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/view_models/note_selection_cubit/note_selection_cubit.dart';
import 'package:note/view_models/note_delete_cubit/note_delete_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class NoteDetailsListItem extends StatelessWidget {
  final NoteEntity note;

  const NoteDetailsListItem({
    super.key,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Slidable(
      key: Key(note.id.toString()), // Unique key for each slidable item
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              // 1. Trigger backend/cubit deletion
              context.read<NoteDeleteCubit>().deleteNoteByEntity(
                    noteEntity: note,
                  );

              // 2. Show feedback
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Deleted note")));
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
            borderRadius: BorderRadius.circular(8.0),
          ),
        ],
      ),
      child: NoteDetailsListItemCard(note: note),
    );
  }
}

class NoteDetailsListItemCard extends StatelessWidget {
  const NoteDetailsListItemCard({
    super.key,
    required this.note,
  });

  final NoteEntity note;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<NoteSelectionCubit>().selectNote(noteEntity: note),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              // Title & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      note.title ?? 'Title',
                      style: AppTextStyles.titleSmall,
                    ),

                    // Subtitle
                    Text(
                      note.category ?? 'Category',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),

              // Trailing
              Text(
                note.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
