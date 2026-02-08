import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/routes/routes.dart';
import 'package:muli_project_managmenet/ui/drawer/drawer_screen.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text_field.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/search_delegate.dart';
import 'package:muli_project_managmenet/ui/main/teacher/bloc/teacher_bloc.dart';
import 'package:muli_project_managmenet/ui/main/teacher/controller/teacher_screen_controller.dart';
import 'package:muli_project_managmenet/ui/main/teacher/widget/teacher_card.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class TeacherScreen extends GetView<TeacherScreenController> {
  const TeacherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      key: controller.mainKey,
      drawer: DrawerScreen(),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            controller.mainKey.currentState!.openDrawer();
          },
          icon: Icon(
            Icons.format_list_bulleted_rounded,
            color: Colors.red.withValues(alpha: 0.4),
          ),
        ),
        title: Text(
          "  المعلمين  ",
          style: AppTextStyle.withColor(AppTextStyle.bodyLarge, Colors.black),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add_outlined),
      ),

      body: SafeArea(
        child: BlocBuilder<TeacherCubit, TeacherState>(
          builder: (context, state) {
            if (state is TeacherProgress) {
              return Center(
                child: Icon(
                  Icons.person_add_disabled,
                  size: 32,
                  color: Colors.white,
                ),
              );
            } else if (state is TeacherSuccess) {
              return SafeArea(
                child: Column(
                  children: [
                    InkWell(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CustomTextField(
                          label: "البحث باستخدام الاسم",
                          prefixIconData: Icons.search,
                        ),
                      ),
                      onTap: () {
                        showSearch(
                          context: context,
                          delegate: MySearchDelegate(teachers: state.teachers),
                        );
                      },
                    ),
                    Expanded(
                      child: ListView.separated(
                        itemCount: state.teachers.length - 1,
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 8);
                        },
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              Get.toNamed(
                                Routes.teacherDetails,
                                arguments: state.teachers[index + 1],
                              );
                            },
                            child: TeacherCard(
                              teacherModel: state.teachers[index + 1],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
