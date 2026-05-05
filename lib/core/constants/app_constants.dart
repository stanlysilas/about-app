import 'package:about_app/data/models/person_model.dart';

class AppConstants {
  static const String reservedPersonId = "core_author";

  static const Person corePerson = Person(
    id: reservedPersonId,
    name: "Stanly Silas",
    designation: "App Author, Core Developer",
    photo: 'assets/app_constants/core_author_photo.jpg',
    isPhotoNetwork: false,
    links: [
      Link(type: 'github', url: 'https://github.com/stanlysilas'),
      Link(type: 'portfolio', url: 'https://stanlysilas.github.io'),
    ],
  );
}
