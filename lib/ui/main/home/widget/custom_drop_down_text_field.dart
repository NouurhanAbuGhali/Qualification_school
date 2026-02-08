import 'package:flutter/material.dart';
import 'package:muli_project_managmenet/utils/app_textstyle.dart';

class CustomDropDownTextField extends StatefulWidget {
  CustomDropDownTextField({
    super.key,
    required this.choices,
    required this.label,
    required this.prefixIconData,
    this.isPassword = false,
  });
  final List<String> choices;
  final String label;
  final IconData prefixIconData;
  final bool isPassword;

  @override
  State<CustomDropDownTextField> createState() =>
      _CustomDropDownTextFieldState();
}

class _CustomDropDownTextFieldState extends State<CustomDropDownTextField> {
  String? _selectedChoice;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    bool _obsecureText = false;
    return Center(
      child: DropdownButtonFormField<String>(
        value: _selectedChoice,

        hint: Text(widget.label),

        items: widget.choices.map((String location) {
          return DropdownMenuItem<String>(
            value: location,
            child: Text(location),
          );
        }).toList(),

        onChanged: (String? newValue) {
          // setState(() {
          //   widget._selectedChoice = newValue;
          // });
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please select a location';
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: widget.label,
          labelStyle: AppTextStyle.withColor(
            AppTextStyle.bodyMedium,
            isDark ? Colors.grey[400]! : Colors.grey[600]!,
          ),
          prefixIcon: Icon(
            widget.prefixIconData,
            color: isDark ? Colors.grey[400]! : Colors.grey[600]!,
          ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _obsecureText = !_obsecureText;
                    });
                  },
                  icon: Icon(
                    _obsecureText ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Theme.of(context).primaryColor),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Theme.of(context).colorScheme.error),
          ),
        ),
      ),
    );
  }
}
