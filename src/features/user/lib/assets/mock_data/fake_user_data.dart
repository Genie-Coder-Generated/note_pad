import 'package:user/domain/entities/user_entity.dart';


import 'package:faker/faker.dart';

List<UserEntity> fakeUsers = List.generate(41, (index) {
  final faker = Faker();
  final i = index + 1;

  return UserEntity(
    uid: "User_$i",
    profilePic: faker.image.loremPicsum(
      width: faker.randomGenerator.integer(300, min: 100),
      height: faker.randomGenerator.integer(300, min: 100),
      random: faker.randomGenerator.integer(9999),
    ),
    name: faker.person.firstName(),
    email: faker.internet.email(),
    mobile: "+8801${faker.randomGenerator.numbers(9, 1).join()}",
    createdAt: faker.date.dateTime(
        minYear: DateTime.now().year - 150, maxYear: DateTime.now().year),
    bio: "${faker.lorem.words(3).join(' ')} $i",
  );
});
