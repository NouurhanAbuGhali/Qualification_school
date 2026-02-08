import 'package:flutter/material.dart';

class FilterBottomSheet {
  FilterBottomSheet._();

  static void show(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder: (context) {
        return Container(width: double.infinity, height: 300);
        //   StatefulBuilder(
        //   builder: (context, setState) {
        //     return Container(
        //       padding: EdgeInsets.all(20),
        //       child: Column(
        //         crossAxisAlignment: CrossAxisAlignment.start,
        //         mainAxisSize: MainAxisSize.max,
        //         children: [
        //           Row(
        //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //             children: [
        //               Text(
        //                 "Filter Product",
        //                 style: AppTextStyle.withColor(
        //                   AppTextStyle.h3,
        //                   Theme.of(context).textTheme.bodyLarge!.color!,
        //                 ),
        //               ),
        //               IconButton(
        //                 onPressed: () {
        //                   Get.back();
        //                 },
        //                 icon: Icon(
        //                   Icons.close,
        //                   color: isDark ? Colors.white : Colors.black,
        //                 ),
        //               ),
        //             ],
        //           ),
        //           SizedBox(height: 24),
        //           Text(
        //             "Price Range",
        //             style: AppTextStyle.withColor(
        //               AppTextStyle.bodyLarge,
        //               Theme.of(context).textTheme.bodyLarge!.color!,
        //             ),
        //           ),
        //           SizedBox(height: 16),
        //           Row(
        //             children: [
        //               Expanded(
        //                 child: TextField(
        //                   decoration: InputDecoration(
        //                     hintText: "Min",
        //                     prefixText: "\$",
        //                     border: OutlineInputBorder(
        //                       borderRadius: BorderRadius.circular(12),
        //                       borderSide: BorderSide(
        //                         color: isDark
        //                             ? Colors.grey[700]!
        //                             : Colors.grey[300]!,
        //                       ),
        //                     ),
        //                   ),
        //                   keyboardType: TextInputType.number,
        //                 ),
        //               ),
        //               SizedBox(width: 16),
        //               Expanded(
        //                 child: TextField(
        //                   decoration: InputDecoration(
        //                     hintText: "Max",
        //                     prefixText: "\$",
        //                     border: OutlineInputBorder(
        //                       borderRadius: BorderRadius.circular(12),
        //                       borderSide: BorderSide(
        //                         color: isDark
        //                             ? Colors.grey[700]!
        //                             : Colors.grey[300]!,
        //                       ),
        //                     ),
        //                   ),
        //                   keyboardType: TextInputType.number,
        //                 ),
        //               ),
        //             ],
        //           ),
        //           SizedBox(height: 24),
        //           Text(
        //             "Categories",
        //             style: AppTextStyle.withColor(
        //               AppTextStyle.bodyLarge,
        //               Theme.of(context).textTheme.bodyLarge!.color!,
        //             ),
        //           ),
        //           SizedBox(height: 16),
        //           Wrap(
        //             spacing: 8,
        //             runSpacing: 8,
        //             children:
        //             [
        //               "All",
        //               "Clothes",
        //               "Bags",
        //               "Accessories",
        //               "Electronic",
        //               "Shoes",
        //             ]
        //                 .map(
        //                   (category) => FilterChip(
        //                 label: Text(category),
        //                 selected: category == "All",
        //                 onSelected: (selected) {},
        //                 backgroundColor: Theme.of(context).cardColor,
        //                 selectedColor: Theme.of(
        //                   context,
        //                 ).primaryColor.withValues(alpha: 0.2),
        //                 labelStyle: AppTextStyle.withColor(
        //                   AppTextStyle.bodyMedium,
        //                   category == "All"
        //                       ? Theme.of(context).primaryColor
        //                       : Theme.of(
        //                     context,
        //                   ).textTheme.bodyLarge!.color!,
        //                 ),
        //               ),
        //             )
        //                 .toList(),
        //           ),
        //           SizedBox(height: 24),
        //           SizedBox(
        //             width: double.infinity,
        //             child: ElevatedButton(
        //               onPressed: () {
        //                 //Get.back<bool>(result: true);
        //               },
        //               style: ElevatedButton.styleFrom(
        //                 backgroundColor: Theme.of(context).primaryColor,
        //                 padding: EdgeInsets.symmetric(vertical: 16),
        //                 shape: RoundedRectangleBorder(
        //                   borderRadius: BorderRadius.circular(12),
        //                 ),
        //               ),
        //               child: Text(
        //                 "Apply Filters",
        //                 style: AppTextStyle.withColor(
        //                   AppTextStyle.buttonMedium,
        //                   Colors.white,
        //                 ),
        //               ),
        //             ),
        //           ),
        //         ],
        //       ),
        //     );
        //   },
        // );
      },
    );
  }
}
