import 'package:flutter/material.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_card.dart';
import 'package:muli_project_managmenet/ui/main/teacher/model/teacher_model.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class TeacherCard extends StatelessWidget {
  const TeacherCard({super.key, required this.teacherModel});
  final TeacherModel teacherModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(12.0),
      clipBehavior: Clip.none,
      elevation: 4.0,
      shadowColor: Colors.red.withValues(alpha: 0.4),
      color: Colors.white,
      child: Container(
        width: double.infinity,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.red.shade100,
                          radius: 16.0,
                          child: Text(
                            "${teacherModel.sequenceNumber}",
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(right: 4.0),
                            child: Text(
                              teacherModel.teacherName ?? " ",
                              overflow: TextOverflow.ellipsis,
                              softWrap: true,
                              maxLines: 1,
                              style: AppTextStyle.withColor(
                                AppTextStyle.bodyMedium,
                                Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(
                      vertical: 6.0,
                      horizontal: 8.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white60,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Row(
                      children: [
                        Text(
                          teacherModel.gender ?? " ",
                          style: AppTextStyle.withColor(
                            AppTextStyle.bodyLarge,
                            Colors.black,
                          ),
                        ),
                        // Text(
                        //   " / 9  سنة" ?? " ",
                        //   // " / ${student.age}" ?? " ",
                        //   style: AppTextStyle.withColor(
                        //     AppTextStyle.bodySmall,
                        //     Colors.black,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CustomText(
                  text: "رقم الهوية : ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                Expanded(
                  child: CustomText(
                    text: teacherModel.teacherId ?? "لا يوجد ",
                    textStyle: AppTextStyle.bodyLarge,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CustomText(
                  text: " رقم وظيفي : ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                Expanded(
                  child: CustomText(
                    text: teacherModel.jobNumber ?? "لا يوجد ",
                    textStyle: AppTextStyle.bodyLarge,
                    isNeedAttriube: false,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CustomText(
                  text: "المسمى الوظيفي  : ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                CustomText(
                  text: teacherModel.jobTitle ?? "لا يوجد ",
                  textStyle: AppTextStyle.bodyLarge,
                  isNeedAttriube: false,
                ),
              ],
            ),
            Row(
              children: [
                CustomText(
                  text: "  رقم الجوال : ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                CustomText(
                  text: teacherModel.phoneNumber != null
                      ? "0${teacherModel.phoneNumber}"
                      : "لا يوجد ",
                  textStyle: AppTextStyle.bodyLarge,
                  isNeedAttriube: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
