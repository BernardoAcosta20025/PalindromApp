import 'package:flutter/material.dart';
import 'package:palindromapp/core/theme/text_styles.dart';

class ResultDisplay extends StatelessWidget {
  final String resultMessage;

  const ResultDisplay({
    super.key,
    required this.resultMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      resultMessage,
      style: AppTextStyles.resultText,
      textAlign: TextAlign.center,
    );
  }
}
