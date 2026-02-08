import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text.dart';
import 'package:muli_project_managmenet/ui/main/teacher/controller/teacher_details_controller.dart';

class TeacherData extends GetView<TeacherDetailsController> {
  const TeacherData({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TeacherDetailsController>(
      builder: (controller) {
        return ListView(
          padding: EdgeInsets.only(
            top: 30.0,
            right: 12.0,
            left: 12.0,
            bottom: 8.0,
          ),
          children: [
            customTextData(
              title: "اسم المعلم : ",
              data: controller.teacherModel.teacherName.toString(),
            ),
            customTextData(
              title: "  رقم الهوية : ",
              data: controller.teacherModel.teacherId.toString(),
            ),
            customTextData(
              title: "رقم الجوال : ",
              data: controller.teacherModel.phoneNumber.toString() ?? " ",
            ),
            customTextData(
              title: "  المسمى الوظيفي :  ",
              data: controller.teacherModel.jobTitle.toString() ?? " ",
            ),
            customTextData(
              title: "تاريخ الميلاد  ",
              data:
                  (controller.teacherModel.dateOfBirthday!
                      .substring(0, 10)
                      .toString()) ??
                  " ",
            ),
            customTextData(
              title: " الرقم الوظيفي : ",
              data: controller.teacherModel.jobNumber.toString() ?? " ",
            ),
            customTextData(
              title: "العنوان : ",
              data: controller.teacherModel.address.toString() ?? " ",
            ),
            customTextData(
              title: " الشهادة :  ",
              data: controller.teacherModel.qualification.toString() ?? " ",
            ),
            customTextData(
              title: "تاريخ التعيين :  ",
              data:
                  (controller.teacherModel.dateOfHiring!
                      .substring(0, 10)
                      .toString()) ??
                  " ",
            ),
            customTextData(
              title: " البنك  :  ",
              data: controller.teacherModel.theBank.toString() ?? " ",
            ),
            customTextData(
              title: " ملاحظات اضافية   :  ",
              data: controller.teacherModel.note.toString() ?? " ",
            ),
          ],
        );
      },
    );
  }
}
