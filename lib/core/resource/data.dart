import 'package:excel/excel.dart';
import 'package:flutter/services.dart';
import 'package:muli_project_managmenet/core/enums/custom_enum.dart';
import 'package:muli_project_managmenet/ui/main/cases/model/cases_model.dart';
import 'package:muli_project_managmenet/ui/main/classes/model/classes_model.dart';
import 'package:muli_project_managmenet/ui/main/home/model/student_model.dart';
import 'package:muli_project_managmenet/ui/main/teacher/model/teacher_model.dart';

import '../constant/constant.dart';

int numberOfDeafCase = 0;
List<StudentModel> students = [];
List<ClassesModel> classes = [];
List<TeacherModel> teachers = [];
int newRowIndex = 0;
late Sheet sheetObject;
Map<String, List<int>> numberOfStudent = {
  Classes.firstGrade.name.toString(): [0, 0],
  Classes.secondGrade.name.toString(): [0, 0],
  Classes.thirdGrade.name.toString(): [0, 0],
  Classes.fourthGrade.name.toString(): [0, 0],
  Classes.fifthGrade.name.toString(): [0, 0],
  Classes.sixthGrade.name.toString(): [0, 0],
  Classes.seventhGrade.name.toString(): [0, 0],
  Classes.eighthGrade.name.toString(): [0, 0],
  Classes.ninthGrade.name.toString(): [0, 0],
};

Future<List<StudentModel>> importExcelFileForStudent() async {
  var data = await rootBundle.load("$assets/$excelFileNameForStudent");
  var bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  var excel = Excel.decodeBytes(bytes);
  sheetObject = excel["ورقة1"];
  newRowIndex = sheetObject.maxRows;
  for (var table in excel.tables.keys) {
    for (var row in excel.tables[table]!.rows) {
      students.add(
        StudentModel(
          sequenceNumber: int.parse(getCellValue(row[0]) ?? '0'),
          name: (getCellValue(row[1])?.toLowerCase()),
          disability: (getCellValue(row[5])),
          gender: ((getCellValue(row[2]))),
          gradeClass: (getCellValue(row[7])),
          guradianId: (getCellValue(row[3])) ?? "0",
          fatherGuradianId: (getCellValue(row[10])),
          dateOfBirthday: (getCellValue(row[4])),
          // age: 3 as IntCellValue,
          phoneNumber: (getCellValue(row[6])),
          semester: (getCellValue(row[8])),
        ),
      );
    }
  }

  for (var student in students) {
    if (student.disability != null) {
      if (student.disability!.trim().contains(" صم".trim())) {
        numberOfDeafCase++;
      }
    }

    if (student.gradeClass!.trim().contains(" أول".trim())) {
      numberOfStudent[Classes.firstGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.firstGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" ثاني".trim())) {
      numberOfStudent[Classes.secondGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.secondGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" ثالث".trim())) {
      numberOfStudent[Classes.thirdGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.thirdGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" رابع".trim())) {
      numberOfStudent[Classes.fourthGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.fourthGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" خامس".trim())) {
      numberOfStudent[Classes.fifthGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.fifthGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" سادس".trim())) {
      numberOfStudent[Classes.sixthGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.sixthGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" سابع".trim())) {
      numberOfStudent[Classes.seventhGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.seventhGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" ثامن".trim())) {
      numberOfStudent[Classes.eighthGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.eighthGrade.name.toString()]![1]++;
      }
    } else if (student.gradeClass!.trim().contains(" تاسع".trim())) {
      numberOfStudent[Classes.ninthGrade.name.toString()]![0]++;
      if (student.gradeClass!.trim().contains(" صم".trim())) {
        numberOfStudent[Classes.ninthGrade.name.toString()]![1]++;
      }
    }
  }
  return students;
}

Future<List<TeacherModel>> importExcelFileForTeacher() async {
  var data = await rootBundle.load("$assets/$excelFileNameForTeacher");
  var bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  var excel = Excel.decodeBytes(bytes);

  for (var table in excel.tables.keys) {
    for (var row in excel.tables[table]!.rows) {
      teachers.add(
        TeacherModel(
          sequenceNumber: int.parse(getCellValue(row[0]) ?? '0'),
          dateOfHiring: (getCellValue(row[5]) ?? " "),
          jobTitle: (getCellValue(row[3]) ?? " "),
          jobNumber: (getCellValue(row[2]) ?? " "),
          appointment: (getCellValue(row[7]) ?? " "),
          salary: (getCellValue(row[9]) ?? " "),
          address: (getCellValue(row[12]) ?? " "),
          qualification: (getCellValue(row[4]) ?? " "),
          section: (getCellValue(row[6]) ?? " "),
          theBank: (getCellValue(row[8]) ?? " "),
          teacherName: (getCellValue(row[1])?.toLowerCase() ?? " "),
          teacherId: (getCellValue(row[14]) ?? " "),
          dateOfBirthday: (getCellValue(row[15]) ?? " "),
          gender: (getCellValue(row[11]) ?? " "),
          phoneNumber: (getCellValue(row[10]) ?? " "),
          note: (getCellValue(row[17]) ?? " "),
          passportNumber: (getCellValue(row[16]) ?? " "),
        ),
      );
    }
  }
  return teachers;
}

Future<List<CasesModel>> importExcelFileForCases() async {
  List<CasesModel> Case = [
    CasesModel(
      casesName: Cases.mentalDelay,
      numberOfCases: (students.length - numberOfDeafCase - 1),
      casesId: Cases.mentalDelay.name,
    ),
    CasesModel(
      casesName: Cases.deaf,
      numberOfCases: numberOfDeafCase,
      casesId: Cases.deaf.name,
    ),
  ];
  return Case;
}

Future<List<ClassesModel>> importExcelFileForClasses() async {
  List<ClassesModel> classes = [
    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.firstGrade.name.toString()]![0] -
            numberOfStudent[Classes.firstGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.firstGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: " الصف الأول ",
      classesName: Classes.firstGrade,
      numberOfStudent: numberOfStudent[Classes.firstGrade.name.toString()]![0],
    ),
    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.secondGrade.name.toString()]![0] -
            numberOfStudent[Classes.secondGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.secondGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: " الصف الثاني ",
      classesName: Classes.secondGrade,
      numberOfStudent: numberOfStudent[Classes.secondGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.thirdGrade.name.toString()]![0] -
            numberOfStudent[Classes.thirdGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.thirdGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: " الصف الثالث ",
      classesName: Classes.thirdGrade,
      numberOfStudent: numberOfStudent[Classes.thirdGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.fourthGrade.name.toString()]![0] -
            numberOfStudent[Classes.fourthGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.fourthGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: " الصف الرابع ",
      classesName: Classes.fourthGrade,
      numberOfStudent: numberOfStudent[Classes.fourthGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.firstGrade.name.toString()]![0] -
            numberOfStudent[Classes.fifthGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.fifthGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: " الصف الخامس ",
      classesName: Classes.fifthGrade,
      numberOfStudent: numberOfStudent[Classes.fifthGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.sixthGrade.name.toString()]![0] -
            numberOfStudent[Classes.sixthGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.sixthGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: "الصف السادس",
      classesName: Classes.sixthGrade,
      numberOfStudent: numberOfStudent[Classes.sixthGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.seventhGrade.name.toString()]![0] -
            numberOfStudent[Classes.seventhGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases:
            numberOfStudent[Classes.seventhGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: "الصف السابع ",
      classesName: Classes.seventhGrade,
      numberOfStudent:
          numberOfStudent[Classes.seventhGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.eighthGrade.name.toString()]![0] -
            numberOfStudent[Classes.eighthGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.eighthGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: "  الصف الثامن ",
      classesName: Classes.eighthGrade,
      numberOfStudent: numberOfStudent[Classes.eighthGrade.name.toString()]![0],
    ),

    ClassesModel(
      mentalCases: CasesModel(
        casesName: Cases.mentalDelay,
        numberOfCases:
            (numberOfStudent[Classes.ninthGrade.name.toString()]![0] -
            numberOfStudent[Classes.ninthGrade.name.toString()]![1]),
        casesId: Cases.mentalDelay.name.toString(),
      ),
      deafCases: CasesModel(
        casesName: Cases.deaf,
        numberOfCases: numberOfStudent[Classes.ninthGrade.name.toString()]![1],
        casesId: Cases.deaf.name.toString(),
      ),
      classesId: "الصف التاسع",
      classesName: Classes.ninthGrade,
      numberOfStudent: numberOfStudent[Classes.ninthGrade.name.toString()]![0],
    ),
  ];

  return classes;
}

void AddStudentToExcelSheet(
  //StudentModel student
) async {
  //await importExcelFileForStudent();
  sheetObject
      .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: newRowIndex))
      .value = getValue(
    "student.name",
  );
  print("??????????????????????????????????????????/ add successful");
}

CellValue getValue(String cell) {
  return cell as CellValue;
}

String? getCellValue(Data? cell) {
  if (cell?.value is IntCellValue) {
    return cell?.value.toString();
  } else if (cell?.value is DoubleCellValue) {
    return cell?.value.toString();
  } else if (cell?.value is TextCellValue) {
    return cell?.value.toString();
  } else if (cell?.value is DateCellValue) {
    return cell?.value.toString();
  } else if (cell?.value is DateTimeCellValue) {
    return cell?.value.toString();
  }
  return null;
}
