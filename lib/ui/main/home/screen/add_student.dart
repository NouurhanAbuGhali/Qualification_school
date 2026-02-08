import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/core/enums/custom_enum.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/add_student_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_drop_down_text_field.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text_field.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class AddStudent extends GetView<AddStudentController> {
  const AddStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_forward_ios, color: Colors.red),
        ),
        title: Text(
          "إضافة طالب جديد",
          style: AppTextStyle.withColor(AppTextStyle.bodyLarge, Colors.black),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: " اسم الطالب ",
                        prefixIconData: Icons.person,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: "  رقم الجوال   ",
                        prefixIconData: Icons.phone_outlined,
                        textInputType: TextInputType.phone,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: "تاريخ الميلاد",
                        prefixIconData: Icons.date_range_outlined,
                        textInputType: TextInputType.datetime,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: "تاريخ الدخول ",
                        prefixIconData: Icons.date_range_outlined,
                        textInputType: TextInputType.datetime,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: " رقم هوية الطفل  ",
                        prefixIconData: Icons.phone_outlined,
                        textInputType: TextInputType.number,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: "  رقم هوية ولي الأمر  ",
                        prefixIconData: Icons.phone_outlined,
                        textInputType: TextInputType.phone,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomDropDownTextField(
                        choices: AppFunction.covertGenderEnumsToString(),
                        label: 'الجنس ',
                        prefixIconData: Icons.transgender,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomDropDownTextField(
                        choices: AppFunction.covertClassesEnumsToString(),
                        label: 'الصف ',
                        prefixIconData: Icons.class_,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomDropDownTextField(
                        choices: AppFunction.covertCasesEnumsToString(),
                        label: 'نوع الاعاقة  ',
                        prefixIconData: Icons.person_remove_alt_1,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CustomTextField(
                        label: "    العنوان    ",
                        prefixIconData: Icons.location_on_outlined,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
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
                    " إضافة الطالب ",
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
