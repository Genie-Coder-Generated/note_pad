class NoteFireStorePathConst {
  static String noteCollection({
    required String userId,
  }) =>
      'users/$userId/notes';

  static String noteById({required String userId, required String noteId}) =>
      '${noteCollection(
        userId: userId,
      )}/$noteId';
}
