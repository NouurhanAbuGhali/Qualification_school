import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/drawer/drawer_screen.dart';
import 'package:muli_project_managmenet/ui/main/cases/bloc/cases_bloc.dart';
import 'package:muli_project_managmenet/ui/main/cases/controller/cases_screen_controller.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/custom_text_field.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/search_delegate.dart';
import 'package:muli_project_managmenet/ui/main/home/widget/student_card.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class CasesScreen extends GetView<CasesScreenController> {
  const CasesScreen({super.key});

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
              " الحالات  ",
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
      body: BlocBuilder<CasesCubit, CasesState>(
        builder: (context, state) {
          if (state is CasesProgress) {
            return Center(
              child: Icon(
                Icons.person_add_disabled,
                size: 32,
                color: Colors.white,
              ),
            );
          } else if (state is CasesSuccess) {
            return SafeArea(
              child: Column(
                children: [
                  //   CustomDropDownTextField(),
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
                        delegate: MySearchDelegate(),
                      );
                    },
                  ),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 30,
                        mainAxisSpacing: 30,
                        crossAxisSpacing: 2,
                        mainAxisExtent: 140,
                      ),
                      itemCount: state.Cases.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            // Get.toNamed(
                            //   Routes.casesCardScreen,
                            //   arguments: state.Cases[index],
                            // );
                          },
                          child: Card(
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
                                      CustomText(
                                        text: " الحالة : ",
                                        isNeedAttriube: false,
                                        textStyle: AppTextStyle.bodyMedium,
                                      ),
                                      Expanded(
                                        child: Container(
                                          child: CustomText(
                                            text:
                                                state.Cases[index].casesId ??
                                                " ",
                                            textStyle: AppTextStyle.bodySmall,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      CustomText(
                                        text: "عدد الحالات  : ",
                                        isNeedAttriube: false,
                                        textStyle: AppTextStyle.bodyMedium,
                                      ),
                                      Expanded(
                                        child: CustomText(
                                          text:
                                              "${state.Cases[index].numberOfCases}" ??
                                              " ",
                                          textStyle: AppTextStyle.bodySmall,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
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
  }
}
