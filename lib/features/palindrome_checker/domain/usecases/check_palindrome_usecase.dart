import 'package:palindromapp/features/palindrome_checker/domain/entities/word_input.dart';

class CheckPalindromeUseCase {
  bool call(WordInput wordInput) {
    final cleanText = wordInput.text.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleanText == cleanText.split('').reversed.join('');
  }
}
