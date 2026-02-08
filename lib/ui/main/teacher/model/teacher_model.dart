class TeacherModel {
  final int sequenceNumber;
  final String? teacherName;
  final String teacherId;
  final String? dateOfHiring;
  final String? jobTitle;
  final String? jobNumber;
  final String? appointment;
  final String? salary;
  final String? address;
  final String? passportNumber;
  final String? qualification;
  final String? section;
  final String? theBank;
  final String? dateOfBirthday;
  final String? gender;
  final String? phoneNumber;
  final String? note;

  TeacherModel({
    required this.sequenceNumber,
    required this.dateOfHiring,
    required this.jobTitle,
    required this.jobNumber,
    required this.appointment,
    required this.salary,
    required this.address,
    this.passportNumber = " ",
    required this.qualification,
    required this.section,
    required this.theBank,
    required this.teacherName,
    required this.teacherId,
    required this.dateOfBirthday,
    required this.gender,
    required this.phoneNumber,
    this.note = " ",
  });

  TeacherModel copyWith({
    int? sequenceNumber,
    String? teacherName,
    String? teacherId,
    String? dateOfHiring,
    String? jobTitle,
    String? jobNumber,
    String? appointment,
    String? salary,
    String? address,
    String? passportNumber,
    String? qualification,
    String? section,
    String? theBank,
    String? dateOfBirthday,
    String? gender,
    String? phoneNumber,
    String? note,
  }) {
    return TeacherModel(
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,
      teacherName: teacherName ?? this.teacherName,
      teacherId: teacherId ?? this.teacherId,
      note: note ?? this.note,
      dateOfBirthday: dateOfBirthday ?? this.dateOfBirthday,
      gender: gender ?? gender,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dateOfHiring: dateOfHiring ?? this.dateOfHiring,
      jobTitle: jobTitle ?? this.jobTitle,
      jobNumber: jobNumber ?? this.jobNumber,
      appointment: appointment ?? this.appointment,
      salary: salary ?? this.salary,
      address: address ?? this.address,
      qualification: qualification ?? this.qualification,
      section: section ?? this.section,
      theBank: theBank ?? this.theBank,
    );
  }

  factory TeacherModel.fromjson(Map<String, dynamic> json) {
    return TeacherModel(
      dateOfBirthday: json["dateOfBirthday"] as String,
      gender: json["gender"] as String,
      teacherName: json["teacherName"] as String,
      teacherId: json["teacherId"] as String,
      phoneNumber: json["phoneNumber"] as String,
      sequenceNumber: json["sequenceNumber"] as int,
      dateOfHiring: json["dateOfHiring"] as String,
      jobTitle: json["jobTitle"] as String,
      jobNumber: json["jobNumber"] as String,
      appointment: json["appointment"] as String,
      salary: json["salary"] as String,
      address: json["address"] as String,
      qualification: json["qualification"] as String,
      section: json["section"] as String,
      theBank: json["theBank"] as String,
      note: json["note"] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    "dateOfBirthday": dateOfBirthday,
    "gender": gender,
    "teacherName": teacherName,
    "teacherId": teacherId,
    "phoneNumber": phoneNumber,
    "sequenceNumber": sequenceNumber,
    "dateOfHiring": dateOfHiring,
    "jobTitle": jobTitle,
    "jobNumber": jobNumber,
    "appointment": appointment,
    "salary": salary,
    "address": address,
    "qualification": qualification,
    "section": section,
    "theBank": theBank,
    "note": note,
  };
}
