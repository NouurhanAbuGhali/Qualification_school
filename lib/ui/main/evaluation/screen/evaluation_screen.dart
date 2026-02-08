import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/routes/routes.dart';
import 'package:muli_project_managmenet/ui/drawer/drawer_screen.dart';
import 'package:muli_project_managmenet/ui/main/evaluation/bloc/evalution_bloc.dart';
import 'package:muli_project_managmenet/ui/main/evaluation/controller/evalution_screen_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_card.dart';
import 'package:muli_project_managmenet/ui/main/teacher/widget/teacher_card.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class EvaluationScreen extends GetView<EvaluationScreenController> {
  const EvaluationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EvaluationScreenController>(
      builder: (controller) {
        return DefaultTabController(
          length: 2,
          child: Scaffold(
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
                    "  التقييمات  ",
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
              bottom: TabBar(
                labelColor: Theme.of(context).primaryColor,
                unselectedLabelColor: Colors.grey[400],
                indicatorColor: Theme.of(context).primaryColor,
                tabs: [
                  Tab(text: "تقييم الطالب "),
                  Tab(text: " تقييم المعلم"),
                ],
              ),
            ),
            body: BlocBuilder<EvalutionCubit, EvaluationState>(
              builder: (context, state) {
                if (state is EvaluationInitial) {
                } else if (state is EvalutionSuccess) {
                  return TabBarView(
                    children: [
                      ListView.builder(
                        itemCount: state.studentsHaveEvaluation.isEmpty
                            ? 1
                            : state.studentsHaveEvaluation.length,
                        itemBuilder: (context, index) {
                          if (state.studentsHaveEvaluation.isEmpty) {
                            return Center(
                              child: Column(
                                children: [
                                  SizedBox(height: 200),
                                  Text(
                                    " لا يوجد طلبة تم تقييمهم ",
                                    style: AppTextStyle.withColor(
                                      AppTextStyle.bodyLarge,
                                      Colors.red.shade300,
                                    ),
                                  ),
                                  Icon(
                                    Icons.person_add_disabled,
                                    color: Colors.red,
                                  ),
                                ],
                              ),
                            );
                          } else {
                            return InkWell(
                              onTap: () {
                                Get.toNamed(
                                  Routes.detailsStudent,
                                  arguments:
                                      state.studentsHaveEvaluation[index],
                                );
                              },
                              child: StudentCard(
                                student: state.studentsHaveEvaluation[index],
                              ),
                            );
                          }
                        },
                      ),

                      ListView.builder(
                        itemCount: state.teachersHaveEvaluation.isEmpty
                            ? 1
                            : state.teachersHaveEvaluation.length,
                        itemBuilder: (context, index) {
                          if (state.teachersHaveEvaluation.isEmpty) {
                            return Center(
                              child: Column(
                                children: [
                                  SizedBox(height: 200),
                                  Text(
                                    " لا يوجد معلمين تم تقييمهم ",
                                    style: AppTextStyle.withColor(
                                      AppTextStyle.bodyLarge,
                                      Colors.red.shade300,
                                    ),
                                  ),
                                  Icon(
                                    Icons.person_add_disabled,
                                    color: Colors.red.shade400,
                                  ),
                                ],
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () {
                              Get.toNamed(
                                Routes.teacherDetails,
                                arguments: state.teachersHaveEvaluation[index],
                              );
                            },
                            child: TeacherCard(
                              teacherModel: state.teachersHaveEvaluation[index],
                            ),
                          );
                        },
                      ),
                    ],
                  );
                }
                return SizedBox();
              },
            ),
          ),
        );
      },
    );
  }
}
