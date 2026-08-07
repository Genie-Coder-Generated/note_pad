import 'package:note/domain/entities/note_entity.dart';


import 'package:faker/faker.dart';

List<NoteEntity> fakeNotes = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return NoteEntity(
    id: "Note_$i",
    title: faker.person.firstName(),
    category: "${faker.lorem.words(3).join(' ')} $i",
    isFavorite: faker.randomGenerator.boolean(),
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    updatedAt: DateTime.now(),
    content: "${faker.lorem.words(3).join(' ')} $i",
  );
});
