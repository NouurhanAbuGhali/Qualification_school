import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/student_data_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class StudentData extends GetView<StudentDetailsController> {
  const StudentData({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StudentDetailsController>(
      builder: (controller) {
        return ListView(
          padding: EdgeInsets.only(
            top: 30.0,
            right: 12.0,
            left: 12.0,
            bottom: 8.0,
          ),
          children: [
            Row(
              children: [
                Container(
                  margin: EdgeInsets.all(8.0),
                  padding: EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    boxShadow: [BoxShadow(offset: Offset(0, 2))],
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  child: Text(
                    "تفاصيل الطالب ",
                    style: AppTextStyle.withColor(
                      AppTextStyle.bodyMedium,
                      Colors.red,
                    ),
                  ),
                ),
              ],
            ),
            customTextData(
              title: "اسم الطالب : ",
              data: controller.student.name.toString() ?? " ",
            ),
            customTextData(
              title: "  رقم الهوية : ",
              data: controller.student.guradianId.toString(),
            ),
            customTextData(
              title: "رقم الجوال : ",
              data: controller.student.phoneNumber.toString(),
            ),
            customTextData(
              title: "الجنس : ",
              data: controller.student.gender.toString(),
            ),
            customTextData(title: "  العمر :  ", data: "  12 سنوات "),
            customTextData(
              title: "  الصف :  ",
              data: controller.student.gradeClass.toString(),
            ),
            // customTextData(
            //   title: "  الفصل الدراسي  :  ",
            //   data: "  الفصل الدراسي الثاني  ",
            // ),
            customTextData(
              title: "تاريخ الميلاد  ",
              data: controller.student.dateOfBirthday.toString(),
            ),
            customTextData(
              title: " نوع الاعاقة : ",
              data: controller.student.disability.toString(),
            ),
            customTextData(
              title: "رقم الهوية ولي الأمر: ",
              data: controller.student.fatherGuradianId.toString(),
            ),

            // customTextData(title: "تاريخ الدخول :  ", data: " 20\\20\\2022 "),
            // customTextData(title: "تاريخ الخروج :  ", data: " 20\\20\\2025 "),
            // customTextData(
            //   title: " الأصل :  ",
            //   data: controller.student.citizen.toString(),
            // ),
          ],
        );
      },
    );
  }
}
