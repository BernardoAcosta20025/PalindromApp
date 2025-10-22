import 'package:palindromapp/features/palindrome_checker/domain/entities/word_input.dart';

abstract class PalindromeRepository {
  Future<bool> checkPalindrome(WordInput wordInput);
}