import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_data.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_evaluation.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_status.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class StudentDetails extends StatelessWidget {
  const StudentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return DefaultTabController(
      length: 3,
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
            " اسم الطالب  ",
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
              Tab(text: "تفاصيل الطالب"),
              Tab(text: " تقييم الطالب"),
              Tab(text: " حالة الطالب"),
            ],
          ),
        ),
        backgroundColor: Colors.white,
        body: TabBarView(
          children: [StudentData(), StudentEvaluation(), StudentStatus()],
        ),
      ),
    );
  }
}
