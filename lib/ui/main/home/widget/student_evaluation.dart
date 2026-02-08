import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/student_data_controller.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class StudentEvaluation extends GetView<StudentDetailsController> {
  const StudentEvaluation({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(() {
        return ListView(
          padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: EdgeInsets.all(8.0),
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    boxShadow: [BoxShadow(offset: Offset(0, 2))],
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  child: Text(
                    "تقييم مستوى الطالب ",
                    style: AppTextStyle.withColor(
                      AppTextStyle.bodyMedium,
                      Colors.red,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    controller.saveStudentEvaluation();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade200,
                    padding: EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 8.0,
                    ),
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
              ],
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Text(
                "مستوى الكتابة ",
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyLarge,
                  Colors.red.shade300,
                ),
              ),
            ),
            Column(
              children: [
                RadioListTile(
                  title: Text("ضعيف", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى الكتابة لدى الطالب أقل من 4 "),

                  value: "bad",
                  groupValue: controller.canWrite.value,
                  onChanged: (value) {
                    controller.canWrite.value = value!;
                  },
                ),
                RadioListTile(
                  title: Text("متوسط", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى الكتابة لدى الطالب ما بين 4 و 7 "),
                  value: "middle",
                  groupValue: controller.canWrite.value,
                  onChanged: (value) {
                    controller.canWrite.value = value!;
                  },
                ),
                RadioListTile(
                  title: Text("جيد", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى الكتابة لدى الطالب أكثر من 7 "),

                  value: "good",
                  groupValue: controller.canWrite.value,
                  onChanged: (value) {
                    controller.canWrite.value = value!;
                  },
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              // decoration: BoxDecoration(
              //   borderRadius: BorderRadius.circular(20.0),
              //   boxShadow: [BoxShadow(offset: Offset(0, 2))],
              //   color: Colors.white.withValues(alpha: 0.9),
              //),
              child: Text(
                "مستوى القراءة ",
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyLarge,
                  Colors.red.shade300,
                ),
              ),
            ),
            Column(
              children: [
                RadioListTile(
                  title: Text("ضعيف", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى القراءة لدى الطالب أقل من 4 "),

                  value: "bad",
                  groupValue: controller.canRead.value,
                  onChanged: (value) {
                    controller.canRead.value = value!;
                  },
                ),
                RadioListTile(
                  title: Text("متوسط", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى القراءة لدى الطالب ما بين 4 و 7 "),
                  value: "middle",
                  groupValue: controller.canRead.value,
                  onChanged: (value) {
                    controller.canRead.value = value!;
                  },
                ),
                RadioListTile(
                  title: Text("جيد", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى القراءة لدى الطالب أكثر من 7 "),

                  value: "good",
                  groupValue: controller.canRead.value,
                  onChanged: (value) {
                    controller.canRead.value = value!;
                  },
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.all(8.0),
              padding: EdgeInsets.all(8.0),
              child: Text(
                "مستوى الدراسي ",
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyLarge,
                  Colors.red.shade300,
                ),
              ),
            ),
            Column(
              children: [
                RadioListTile(
                  title: Text("ضعيف", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى الدراسي لدى الطالب أقل من 4 "),

                  value: "bad",
                  groupValue: controller.canStudy.value,
                  onChanged: (value) {
                    controller.canStudy.value = value!;
                  },
                ),
                RadioListTile(
                  title: Text("متوسط", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى الدراسي لدى الطالب ما بين 4 و 7 "),
                  value: "middle",
                  groupValue: controller.canStudy.value,
                  onChanged: (value) {
                    controller.canStudy.value = value!;
                  },
                ),
                RadioListTile(
                  title: Text("جيد", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("مستوى الدراسي لدى الطالب أكثر من 7 "),

                  value: "good",
                  groupValue: controller.canStudy.value,
                  onChanged: (value) {
                    controller.canStudy.value = value!;
                  },
                ),
              ],
            ),
          ],
        );
      }),
    );
  }
}
