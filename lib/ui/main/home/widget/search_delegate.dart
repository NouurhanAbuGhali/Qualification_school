import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/routes/routes.dart';
import 'package:muli_project_managmenet/ui/main/home/model/student_model.dart';
import 'package:muli_project_managmenet/ui/main/teacher/model/teacher_model.dart';

class MySearchDelegate extends SearchDelegate {
  final List<TeacherModel>? teachers;

  final List<StudentModel>? students;

  MySearchDelegate({this.teachers, this.students});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget buildResults(BuildContext context) {
    final List result;
    if (teachers == null) {
      result = students!.where((student) {
        return (student.name!.toLowerCase().contains(query.toLowerCase()));
      }).toList();
    } else {
      result = teachers!.where((teacher) {
        return (teacher.teacherName!.toLowerCase().contains(
              query.toLowerCase(),
            ) ||
            (teacher.teacherId.contains(query)));
      }).toList();
    }

    return Expanded(
      child: ListView.builder(
        itemCount: result.length - 1,
        itemBuilder: (context, index) {
          if (result != null) {
            if (students != null) {
              return InkWell(
                onTap: () {
                  Get.toNamed(
                    Routes.detailsStudent,
                    arguments: students![result[index + 1].sequenceNumber],
                  );
                },
                child: ListTile(title: Text(result[index + 1].name.toString())),
              );
            } else {
              return InkWell(
                onTap: () {
                  Get.toNamed(
                    Routes.teacherDetails,
                    arguments: teachers![result[index + 1].sequenceNumber],
                  );
                },
                child: ListTile(
                  title: Text(result[index + 1].teacherName.toString()),
                ),
              );
            }
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_forward_ios),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final result;
    if (teachers == null) {
      result = students!.where((student) {
        return (student.name!.toLowerCase().contains(query.toLowerCase()));
      }).toList();
    } else {
      result = teachers!.where((teacher) {
        return (teacher.teacherName!.toLowerCase().contains(
          query.toLowerCase(),
        ));
      }).toList();
    }

    return Expanded(
      child: ListView.builder(
        itemCount: result.length - 1,
        itemBuilder: (context, index) {
          if (students != null) {
            return InkWell(
              onTap: () {
                Get.toNamed(
                  Routes.detailsStudent,
                  arguments: students![result[index + 1].sequenceNumber],
                );
              },
              child: ListTile(title: Text(result[index + 1].name.toString())),
            );
          } else {
            return InkWell(
              onTap: () {
                Get.toNamed(
                  Routes.teacherDetails,
                  arguments: teachers![result[index + 1].sequenceNumber],
                );
              },
              child: ListTile(
                title: Text(result[index + 1].teacherName.toString()),
              ),
            );
          }
        },
      ),
    );
  }
}
