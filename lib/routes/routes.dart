import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/cases/controller/cases_card_controller.dart';
import 'package:muli_project_managmenet/ui/main/cases/controller/cases_screen_controller.dart';
import 'package:muli_project_managmenet/ui/main/cases/screen/cases_screen.dart';
import 'package:muli_project_managmenet/ui/main/cases/widget/cases_card.dart';
import 'package:muli_project_managmenet/ui/main/classes/controller/classes_controller.dart';
import 'package:muli_project_managmenet/ui/main/classes/screen/classes_screen.dart';
import 'package:muli_project_managmenet/ui/main/evaluation/controller/evalution_screen_controller.dart';
import 'package:muli_project_managmenet/ui/main/evaluation/screen/evaluation_screen.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/add_student_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/main_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/student_data_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/screen/add_student.dart';
import 'package:muli_project_managmenet/ui/main/home/screen/main_screen.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_details_student.dart';
import 'package:muli_project_managmenet/ui/main/teacher/controller/teacher_details_controller.dart';
import 'package:muli_project_managmenet/ui/main/teacher/controller/teacher_screen_controller.dart';
import 'package:muli_project_managmenet/ui/main/teacher/screen/teacher_screen.dart';
import 'package:muli_project_managmenet/ui/main/teacher/widget/teacher_details.dart';
import 'package:muli_project_managmenet/ui/splash/binding/splash_binding.dart';
import 'package:muli_project_managmenet/ui/splash/binding/splash_binding2.dart';
import 'package:muli_project_managmenet/ui/splash/screen/splashScreen.dart';
import 'package:muli_project_managmenet/ui/splash/screen/splashSreen2.dart';

abstract class Routes {
  Routes._();

  static const splashScreen = _Paths.splashScreen;
  static const splashScreen2 = _Paths.splashScreen2;
  static const mainScreen = _Paths.mainScreen;
  static const detailsStudent = _Paths.detailsStudent;
  static const addStudent = _Paths.addStudent;
  static const teacherScreen = _Paths.teacherScreen;
  static const teacherDetails = _Paths.teacherDetails;
  static const casesScreen = _Paths.casesScreen;
  static const casesCardScreen = _Paths.casesCardScreen;
  static const classesScreen = _Paths.classesScreen;
  static const evaluationScreen = _Paths.evaluationScreen;
}

abstract class _Paths {
  _Paths._();

  static const splashScreen = "/";
  static const splashScreen2 = "/SplashScreen2";
  static const mainScreen = "/mainScreen";
  static const detailsStudent = "/detailsStudent";
  static const addStudent = "/addStudent";
  static const teacherScreen = "/teacherScreen";
  static const teacherDetails = "/teacherDetails";
  static const casesScreen = "/casesScreen";
  static const casesCardScreen = "/casesCardScreen";
  static const classesScreen = "/classesScreen";
  static const evaluationScreen = "/evaluationScreen";
}

class AppPages {
  // static final initialPage = Routes.mainScreen;
  static final initialPage = Routes.splashScreen;
  static final List<GetPage<dynamic>> pages = [
    GetPage(
      name: _Paths.splashScreen,
      page: () {
        return SplashScreen();
      },
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.splashScreen2,
      page: () {
        return Splashscreen2();
      },
      binding: SplashBinding2(),
    ),

    GetPage(
      name: _Paths.mainScreen,
      page: () {
        return MainScreen();
      },
      binding: BindingsBuilder(() {
        Get.put<MainScreenController>(MainScreenController());
      }),
    ),
    GetPage(
      name: _Paths.detailsStudent,
      binding: BindingsBuilder(() {
        Get.put<StudentDetailsController>(StudentDetailsController());
      }),
      page: () {
        return StudentDetails();
      },
    ),
    GetPage(
      name: _Paths.addStudent,
      binding: BindingsBuilder(() {
        Get.put<AddStudentController>(AddStudentController());
      }),
      page: () {
        return AddStudent();
      },
    ),
    GetPage(
      name: _Paths.teacherScreen,
      binding: BindingsBuilder(() {
        Get.put<TeacherScreenController>(TeacherScreenController());
      }),
      page: () {
        return TeacherScreen();
      },
    ),
    GetPage(
      name: _Paths.teacherDetails,
      binding: BindingsBuilder(() {
        Get.put<TeacherDetailsController>(TeacherDetailsController());
      }),
      page: () {
        return TeacherDetails();
      },
    ),
    GetPage(
      name: _Paths.casesScreen,
      binding: BindingsBuilder(() {
        Get.put<CasesScreenController>(CasesScreenController());
      }),
      page: () {
        return CasesScreen();
      },
    ),
    GetPage(
      name: _Paths.casesCardScreen,
      binding: BindingsBuilder(() {
        Get.put<CasesCardController>(CasesCardController());
      }),
      page: () {
        return CasesCard();
      },
    ),
    GetPage(
      name: _Paths.classesScreen,
      binding: BindingsBuilder(() {
        Get.put<ClassesController>(ClassesController());
      }),
      page: () {
        return ClassesScreen();
      },
    ),
    GetPage(
      name: _Paths.evaluationScreen,
      binding: BindingsBuilder(() {
        Get.put<EvaluationScreenController>(EvaluationScreenController());
      }),
      page: () {
        return EvaluationScreen();
      },
    ),
  ];
}
