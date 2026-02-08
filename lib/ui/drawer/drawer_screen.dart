import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/routes/routes.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 250,
      child: Container(
        decoration: BoxDecoration(color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.only(top: 20),
              child: CustomListTile(
                title: " القائمة الرئيسية",
                icon: Icons.person,
                onTap: () {
                  Get.offNamed(Routes.mainScreen);
                },
              ),
            ),
            CustomListTile(
              title: "  المعلمين  ",
              icon: Icons.school_outlined,
              onTap: () {
                Get.offNamed(Routes.teacherScreen);
              },
            ),
            CustomListTile(
              title: " الصفوف",
              icon: Icons.class_outlined,
              onTap: () {
                Get.offNamed(Routes.classesScreen);
              },
            ),

            CustomListTile(
              title: "   التقييم ",
              icon: Icons.check_circle_outline,
              onTap: () {
                Get.toNamed(Routes.evaluationScreen);
              },
            ),
            CustomListTile(
              title: "  الحالات  ",
              icon: Icons.bar_chart_outlined,
              onTap: () {
                Get.toNamed(Routes.casesScreen);
              },
            ),
            CustomListTile(
              title: "  أولياء الأمور   ",
              icon: Icons.people_outline,
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.only(bottom: 30),
              child: CustomListTile(
                title: "   تسجيل الخروج  ",
                icon: Icons.bar_chart_outlined,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
  });

  final String title;
  final IconData icon;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(bottom: 6.0, left: 6.0, right: 6.0),
        child: ListTile(leading: Icon(icon), title: Text(title)),
      ),
    );
  }
}
