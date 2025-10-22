import 'package:palindromapp/core/usecases/usecase.dart';
import 'package:palindromapp/features/palindrome_checker/domain/entities/word_input.dart';
import 'package:palindromapp/features/palindrome_checker/domain/repositories/palindrome_repository.dart';

class CheckPalindrome extends UseCase<bool, WordInput> { // Now returns bool
  final PalindromeRepository repository;

  CheckPalindrome(this.repository);

  @override
  Future<bool> call(WordInput params) async { // Now returns bool
    return await repository.checkPalindrome(params);
  }
}