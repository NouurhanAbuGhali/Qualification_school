import 'package:flutter/material.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class customTextData extends StatelessWidget {
  final String title;
  final String? data;
  const customTextData({super.key, required this.title, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyle.withColor(
                AppTextStyle.bodyMedium,
                Colors.black,
              ),
            ),
          ),
          Expanded(
            child: Text(
              data ?? " ",
              style: AppTextStyle.withColor(
                AppTextStyle.bodyMedium,
                Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
