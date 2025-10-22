import 'package:palindromapp/features/palindrome_checker/domain/entities/word_input.dart';
import 'package:palindromapp/features/palindrome_checker/domain/usecases/check_palindrome_usecase.dart'; // Import the new use case

abstract class PalindromeRemoteDataSource {
  Future<bool> checkPalindrome(WordInput wordInput);
}

class PalindromeRemoteDataSourceImpl implements PalindromeRemoteDataSource {
  final CheckPalindromeUseCase checkPalindromeUseCase; // Inject the use case

  PalindromeRemoteDataSourceImpl({required this.checkPalindromeUseCase}); // Constructor

  @override
  Future<bool> checkPalindrome(WordInput wordInput) {
    // Simulate a network call, but use the domain use case for the actual check
    return Future.value(checkPalindromeUseCase(wordInput));
  }
}