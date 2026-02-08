import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/config/localization/localozation_service.dart';
import 'package:muli_project_managmenet/core/getStorage/get_storage.dart';
import 'package:muli_project_managmenet/core/sharedPrefence/sharedPreference.dart';
import 'package:muli_project_managmenet/routes/routes.dart';
import 'package:muli_project_managmenet/ui/main/cases/bloc/cases_bloc.dart';
import 'package:muli_project_managmenet/ui/main/classes/bloc/classes_bloc.dart';
import 'package:muli_project_managmenet/ui/main/evaluation/bloc/evalution_bloc.dart';
import 'package:muli_project_managmenet/ui/main/home/bloc/student_bloc.dart';
import 'package:muli_project_managmenet/ui/main/teacher/bloc/teacher_bloc.dart';
import 'package:muli_project_managmenet/utils/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //WidgetsFlutterBinding.ensureInitialized();
  // AddStudentToExcelSheet();
  await MyGetStorage.init();
  await MySharedPreference.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<StudentCubit>(create: (context) => StudentCubit()),
        BlocProvider<TeacherCubit>(create: (context) => TeacherCubit()),
        BlocProvider<CasesCubit>(create: (context) => CasesCubit()),
        BlocProvider<ClassesCubit>(create: (context) => ClassesCubit()),
        BlocProvider<EvalutionCubit>(create: (context) => EvalutionCubit()),
      ],

      child: ScreenUtilInit(
        designSize: Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        useInheritedMediaQuery: true,
        rebuildFactor: (old, data) => true,
        child: GetMaterialApp(
          theme: ThemeMode.system == ThemeMode.dark
              ? AppThemes.dark
              : AppThemes.light,

          translations: LocalizationService.getInstance(),
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: LocalizationService.defualtLanguage,
          //locale:Get.deviceLocale,
          supportedLocales: LocalizationService.supportedLanguage.values,
          debugShowCheckedModeBanner: false,
          title: 'Coffee Bean',
          getPages: AppPages.pages,
          initialRoute: AppPages.initialPage,
        ),
      ),
    );
  }
}
