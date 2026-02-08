import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/teacher/controller/teacher_details_controller.dart';
import 'package:muli_project_managmenet/ui/main/teacher/widget/teacher_data.dart';
import 'package:muli_project_managmenet/ui/main/teacher/widget/teacher_evaluation.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class TeacherDetails extends GetView<TeacherDetailsController> {
  const TeacherDetails({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          title: Text(
            " اسم المعلم  ",
            style: AppTextStyle.withColor(
              AppTextStyle.h3,
              isDark ? Colors.white : Colors.black,
            ),
          ),
          bottom: TabBar(
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: isDark ? Colors.grey[400] : Colors.grey[600],
            indicatorColor: Theme.of(context).primaryColor,
            tabs: [
              Tab(text: "تفاصيل المعلم "),
              Tab(text: " تقييم المعلم"),
            ],
          ),
        ),
        backgroundColor: Colors.white,
        body: TabBarView(
          children: [
            TeacherData(),
            TeacherEvaluation(),
          ],
        ),
      ),
    );
  }
}
