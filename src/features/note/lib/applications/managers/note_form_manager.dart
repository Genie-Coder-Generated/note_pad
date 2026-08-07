import 'package:note/domain/entities/note_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class NoteFormManager {
  NoteFormManager({
    required this.titleFieldCubit,
    required this.categoryFieldCubit,
    required this.isFavoriteSwitchCubit,
    required this.contentFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit titleFieldCubit;

  final TextFieldCubit categoryFieldCubit;

  final SwitchCubit isFavoriteSwitchCubit;

  final TextFieldCubit contentFieldCubit;

  // ------- Getters -------

  TextFieldCubit get titleCubit => titleFieldCubit;

  TextFieldCubit get categoryCubit => categoryFieldCubit;

  SwitchCubit get isFavoriteCubit => isFavoriteSwitchCubit;

  TextFieldCubit get contentCubit => contentFieldCubit;

  // ------- Value getters -------

  String? get title => titleFieldCubit.state.value;

  String? get category => categoryFieldCubit.state.value;

  bool? get isFavorite => isFavoriteSwitchCubit.state.value;

  String? get content => contentFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    titleFieldCubit.clear();

    categoryFieldCubit.clear();

    isFavoriteSwitchCubit.clear();

    contentFieldCubit.clear();

    debugPrint('NoteFormManager | clear |'
        '\n title: ${titleFieldCubit.state.value}'
        '\n category: ${categoryFieldCubit.state.value}'
        '\n isFavorite: ${isFavoriteSwitchCubit.state.value}'
        '\n content: ${contentFieldCubit.state.value}');
  }

  /// ------- Get NoteEntity from form -------
  NoteEntity? getNoteEntity({
    String? noteId,
  }) {
    // Validation is only required if creating a new note
    final bool isCreating = noteId == null;

    if (!validate(isCreating: isCreating)) return null;

    return NoteEntity(
      id: noteId,
      title: title,
      category: category,
      isFavorite: isFavorite,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      content: content,
    );
  }
}
