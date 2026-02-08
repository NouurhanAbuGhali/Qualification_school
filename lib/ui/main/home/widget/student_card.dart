import 'package:flutter/material.dart';
import 'package:muli_project_managmenet/ui/main/home/model/student_model.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({super.key, required this.student});
  final StudentModel student;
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
                            "${student.sequenceNumber}",
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(right: 4.0),
                            child: Text(
                              student.name ?? " ",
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
                          student.gender ?? " ",
                          style: AppTextStyle.withColor(
                            AppTextStyle.bodySmall,
                            Colors.black,
                          ),
                        ),
                        Text(
                          " / 9  سنة" ?? " ",
                          // " / ${student.age}" ?? " ",
                          style: AppTextStyle.withColor(
                            AppTextStyle.bodySmall,
                            Colors.black,
                          ),
                        ),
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
                  child: Container(
                    child: CustomText(
                      text: student.guradianId ?? " ",
                      textStyle: AppTextStyle.bodyLarge,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CustomText(
                  text: " نوع الاعاقة :  ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                Expanded(
                  child: CustomText(
                    text: student.disability ?? " ",
                    textStyle: AppTextStyle.bodyLarge,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                CustomText(
                  text: "الصف  : ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                CustomText(
                  text: student.gradeClass ?? " ",
                  textStyle: AppTextStyle.bodyLarge,
                ),
                CustomText(
                  text: "العنوان ",
                  isNeedAttriube: false,
                  textStyle: AppTextStyle.bodyMedium,
                ),
                CustomText(
                  text: student.semester ?? " ",
                  textStyle: AppTextStyle.bodyLarge,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.isNeedAttriube = true,
    required this.textStyle,
  });

  final String text;
  final bool isNeedAttriube;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: isNeedAttriube ? 99 : null,
        child: Text(
          text,
          overflow: isNeedAttriube ? TextOverflow.ellipsis : null,
          softWrap: isNeedAttriube ? false : null,
          maxLines: isNeedAttriube ? 1 : null,
          style: AppTextStyle.withColor(textStyle, Colors.black),
        ),
      ),
    );
  }
}
