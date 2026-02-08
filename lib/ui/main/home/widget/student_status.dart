import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/student_data_controller.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class StudentStatus extends GetView<StudentDetailsController> {
  const StudentStatus({super.key});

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
                    "حالة الطالب ",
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
                "العلاج الذي يخضع له الطالب ",
                style: AppTextStyle.withColor(
                  AppTextStyle.bodyLarge,
                  Colors.red.shade300,
                ),
              ),
            ),
            Column(
              children: [
                CheckboxListTile(
                  title: Text("علاج نطقي ", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("هل يخضع الطلاب للعلاج النطفي "),

                  value: controller.speechTherapy.value,
                  onChanged: (value) {
                    controller.speechTherapy.value = value!;
                  },
                ),
                CheckboxListTile(
                  title: Text(
                    "علاج الطبيعي ",
                    style: TextStyle(fontSize: 14.0),
                  ),
                  subtitle: Text("هل يخضع الطلاب للعلاج الطبيعي "),

                  value: controller.physicalTherapy.value,
                  onChanged: (value) {
                    controller.physicalTherapy.value = value!;
                  },
                ),
                CheckboxListTile(
                  title: Text("علاج وظيفي ", style: TextStyle(fontSize: 14.0)),
                  subtitle: Text("هل يخضع الطلاب للعلاج الوظيفي "),

                  value: controller.occupationalTherapy.value,
                  onChanged: (value) {
                    controller.occupationalTherapy.value = value!;
                  },
                ),
              ],
            ),
          ],
        );
      }),
    );
    ;
  }
}
