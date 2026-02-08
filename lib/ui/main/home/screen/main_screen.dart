import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/routes/routes.dart';
import 'package:muli_project_managmenet/ui/drawer/drawer_screen.dart';
import 'package:muli_project_managmenet/ui/main/home/bloc/student_bloc.dart';
import 'package:muli_project_managmenet/ui/main/home/controller/main_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/search_delegate.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_card.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class MainScreen extends GetView<MainScreenController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainScreenController>(
      builder: (controller) {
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
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Hero(
                    tag: "icon",
                    child: Icon(
                      Icons.handshake_outlined,
                      size: 18,
                      color: Colors.red.shade300,
                    ),
                  ),
                ),
                Text(
                  " أهلا بك في مدرسة التأهيل ",
                  style: AppTextStyle.withColor(
                    AppTextStyle.bodyLarge,
                    Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  softWrap: true,
                ),
              ],
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications,
                  size: 24,
                  color: Colors.red.withValues(alpha: 0.3),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.more_vert,
                  size: 24,
                  color: Colors.black.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.redAccent,
            onPressed: () {
              Get.toNamed(Routes.addStudent);
              //  FilterBottomSheet.show(context);
              //   showSearch(context: context, delegate: MySearchDelegate());
            },
            child: Icon(Icons.add),
          ),
          body: BlocBuilder<StudentCubit, StudentState>(
            builder: (context, state) {
              if (state is StudentProgress) {
                return Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [Icon(Icons.person_add_disabled, size: 32)],
                  ),
                );
              } else if (state is StudentSuccess) {
                return SafeArea(
                  child: Column(
                    children: [
                      InkWell(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Container(
                            child: Text(
                              "البحث باستخدام الاسم",
                              style: AppTextStyle.withColor(
                                AppTextStyle.bodyMedium,
                                Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        onTap: () {
                          showSearch(
                            context: context,
                            delegate: MySearchDelegate(students: state.student),
                          );
                        },
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: state.student.length - 1,
                          // separatorBuilder: (context, index) {
                          //   return SizedBox(height: 8);
                          // },
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () {
                                Get.toNamed(
                                  Routes.detailsStudent,
                                  arguments: state.student[index + 1],
                                );
                              },
                              child: StudentCard(
                                student: state.student[index + 1],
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
        );
      },
    );
  }
}
