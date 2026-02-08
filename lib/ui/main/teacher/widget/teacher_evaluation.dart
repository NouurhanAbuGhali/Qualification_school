import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text_field.dart';
import 'package:muli_project_managmenet/ui/main/teacher/controller/teacher_details_controller.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class TeacherEvaluation extends GetView<TeacherDetailsController> {
  const TeacherEvaluation({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(() {
        return ListView(
          //mainAxisAlignment: MainAxisAlignment.center,
          //ScrossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(8.0),
              margin: EdgeInsets.all(2.0),
              child: CustomTextField(
                initalValue: controller.jobDuties.value,
                maxLine: 3,
                label: " مهام أساسية ",
                textInputType: TextInputType.text,
                prefixIconData: Icons.description_sharp,
                onChanged: (value) {
                  controller.jobDuties.value = value;
                },
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(8.0),
              margin: EdgeInsets.all(2.0),
              child: CustomTextField(
                maxLine: 3,
                initalValue: controller.externalParticipation.value,
                textInputType: TextInputType.text,
                label: " مهام خارجية ",
                prefixIconData: Icons.description_sharp,
                onChanged: (value) {
                  controller.externalParticipation.value = value;
                },
              ),
            ),

            Container(
              padding: EdgeInsets.all(8.0),
              margin: EdgeInsets.all(2.0),
              width: double.infinity,
              child: CustomTextField(
                initalValue: controller.additionalTasks.value,
                maxLine: 3,
                textInputType: TextInputType.text,
                label: " مهام اضافية",
                prefixIconData: Icons.description_sharp,
                onChanged: (value) {
                  controller.additionalTasks.value = value;
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(8.0),
              margin: EdgeInsets.all(2.0),
              width: double.infinity,
              child: CustomTextField(
                initalValue: controller.comments.value,

                maxLine: 3,
                textInputType: TextInputType.text,
                label: "ملاحظات  ",
                prefixIconData: Icons.description_sharp,
                onChanged: (value) {
                  controller.comments.value = value;
                },
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  controller.saveTeacherEvaluation();
                  // Get.back();
                },
                style: ElevatedButton.styleFrom(
                  elevation: 2,
                  backgroundColor: Colors.red.shade200,
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
                child: Text(
                  "  حفظ التعديلات  ",
                  style: AppTextStyle.withColor(
                    AppTextStyle.buttonMedium,
                    Colors.white,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
