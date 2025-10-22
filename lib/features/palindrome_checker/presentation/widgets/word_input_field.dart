import 'package:flutter/material.dart';
import 'package:palindromapp/core/theme/text_styles.dart';

class WordInputField extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const WordInputField({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Enter text',
        labelStyle: AppTextStyles.inputLabel, // Apply inputLabel style
        border: const OutlineInputBorder(),
      ),
    );
  }
}
