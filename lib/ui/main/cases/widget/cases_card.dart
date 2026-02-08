import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:muli_project_managmenet/ui/main/cases/controller/cases_card_controller.dart';

class CasesCard extends GetView<CasesCardController> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<CasesCardController>(
      builder: (controller) {
        return Card(
          color: Colors.blue,
          elevation: 2,
          margin: EdgeInsets.all(8.0),
          child: Text(
            "${controller.cases.numberOfCases}",
            style: TextStyle(color: Colors.red),
          ),
        );
      },
    );
  }
}
