import 'package:flutter/material.dart';

class CourseInputField extends StatelessWidget {
  final int? value;
  final List<CourseOption> options;
  final ValueChanged<int?> onChanged;
  final String hintText;
  final IconData icon;
  final String validator;

  const CourseInputField({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.hintText,
    required this.icon,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    // Проверяем, совпадает ли текущее value с одним из options
    final currentValue = (value != null &&
            options.any((option) => option.id == value))
        ? value
        : null;

    return DropdownButtonFormField<int>(
      value: currentValue,
      isExpanded: true,
      items: options
          .map(
            (option) => DropdownMenuItem<int>(
              value: option.id,
              child: Text(option.name),
            ),
          )
          .toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        prefixIcon: Icon(icon, color: Colors.grey),
      ),
      validator: (value) {
        if (value == null) {
          return validator;
        }
        return null;
      },
    );
  }
}


class CourseOption {
  final int id;
  final String name;

  CourseOption({required this.id, required this.name});
}
