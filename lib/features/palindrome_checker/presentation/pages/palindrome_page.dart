import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/cubit/palindrome_state.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/widgets/word_input_field.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/widgets/result_display.dart';
import 'package:palindromapp/core/theme/button_styles.dart';
import 'package:palindromapp/core/theme/text_styles.dart';

class PalindromePage extends StatelessWidget {
  const PalindromePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Palindrome Checker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            WordInputField(
              onChanged: (value) {
                context.read<PalindromeCubit>().updateWord(value);
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              style: AppButtonStyles.elevatedButtonStyle,
              onPressed: () {
                context.read<PalindromeCubit>().checkWord();
              },
              child: const Text('Check Palindrome'),
            ),
            const SizedBox(height: 20),
            BlocBuilder<PalindromeCubit, PalindromeState>(
              builder: (context, state) {
                if (state.word.isEmpty && !state.isEvaluated) {
                  return Text(
                    state.resultMessage,
                    style: AppTextStyles.inputLabel,
                  );
                } else if (!state.isEvaluated && state.word.isNotEmpty) {
                  return const CircularProgressIndicator();
                } else {
                  return ResultDisplay(resultMessage: state.resultMessage);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
