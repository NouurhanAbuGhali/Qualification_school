enum Cases { mentalDelay, deaf }

enum Classes {
  firstGrade,
  secondGrade,
  thirdGrade,
  fourthGrade,
  fifthGrade,
  sixthGrade,
  seventhGrade,
  eighthGrade,
  ninthGrade,
}

enum SocialStatus { married, single, divorce, widow }

enum Gender { male, female }

class AppFunction {
  AppFunction._();

  static List<String> covertClassesEnumsToString() {
    List<String> data = [];

    data.addAll(
      Classes.values.map((e) {
        switch (e) {
          case Classes.firstGrade:
            return "صف أول ";
          case Classes.secondGrade:
            return "صف ثاني ";
          case Classes.thirdGrade:
            return "صف ثالث ";
          case Classes.fourthGrade:
            return "صف رابع ";
          case Classes.fifthGrade:
            return "صف خامس ";
          case Classes.sixthGrade:
            return "صف سادس ";
          case Classes.seventhGrade:
            return "صف سابع ";
          case Classes.eighthGrade:
            return "صف ثامن ";
          case Classes.ninthGrade:
            return "صف تاسع ";
        }
      }),
    );
    return data;
  }

  static List<String> covertCasesEnumsToString() {
    List<String> data = [];

    data.addAll(
      Cases.values.map((e) {
        switch (e) {
          case Cases.deaf:
            return "صم";
          case Cases.mentalDelay:
            return "تأخر عقلي";
        }
      }),
    );
    return data;
  }

  static List<String> covertSocialStatusEnumsToString() {
    List<String> data = [];
    data.addAll(
      SocialStatus.values.map((e) {
        switch (e) {
          case SocialStatus.single:
            return "غير مرتبط";
          case SocialStatus.married:
            return "متزوج";
          case SocialStatus.divorce:
            return "مطلق";
          case SocialStatus.widow:
            return "أرمل";
        }
      }),
    );
    return data;
  }

  static List<String> covertGenderEnumsToString() {
    List<String> data = [];

    data.addAll(
      Gender.values.map((e) {
        switch (e) {
          case Gender.female:
            return "أنثى";
          case Gender.male:
            return "ذكر";
        }
      }),
    );
    return data;
  }
}

// TODO convert the enums to list of string using an OOP
// TODO active
