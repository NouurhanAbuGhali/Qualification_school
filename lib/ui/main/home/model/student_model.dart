import 'package:excel/excel.dart';

class StudentModel {
  final int sequenceNumber;

  final String? dateOfBirthday;
  final String? name;
  final String? phoneNumber;
  final String? gender;
  final IntCellValue? age;
  final String? disability;
  final String? gradeClass;
  final String? semester;
  final String guradianId;
  final String? fatherGuradianId;

  StudentModel({
    required this.sequenceNumber,
    this.name,
    this.dateOfBirthday,
    this.phoneNumber,
    this.gender,
    this.age,
    this.disability,
    this.gradeClass,
    this.semester,
    required this.guradianId,
    this.fatherGuradianId,
  });

  StudentModel copyWith({
    int? sequenceNumber,
    String? fatherGuradianId,
    String? name,
    String? dateOfBirthday,
    String? phoneNumber,
    String? gender,
    IntCellValue? age,
    String? disability,
    String? gradeClass,
    String? semester,
    String? guradianId,
  }) {
    return StudentModel(
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,

      fatherGuradianId: fatherGuradianId ?? this.fatherGuradianId,
      name: name ?? this.name,
      dateOfBirthday: dateOfBirthday ?? this.dateOfBirthday,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      disability: disability ?? this.disability,
      gradeClass: gradeClass ?? this.gradeClass,
      semester: semester ?? this.semester,
      guradianId: guradianId ?? this.guradianId,
    );
  }

  factory StudentModel.fromjson(Map<String, dynamic> json) {
    return StudentModel(
      sequenceNumber: json["sequenceNumber"] as int,
      dateOfBirthday: json["dateOfBirthday"] as String,
      fatherGuradianId: json["fatherGuradianId"] as String,
      name: json["name"] as String,
      phoneNumber: json["phoneNumber"] as String,
      gender: json["gender"] as String,
      age: json["age"] as IntCellValue,
      disability: json["disability"] as String,
      gradeClass: json["gradeClass"] as String,
      semester: json["semester"] as String,
      guradianId: json["guradianId"] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    "sequenceNumber": sequenceNumber,
    "name": name,
    "phoneNumber": phoneNumber,
    "gender": gender,
    "age": age,
    "disability": disability,
    "gradeClass": gradeClass,
    "semester": semester,
    "guradianId": guradianId,
  };
}
