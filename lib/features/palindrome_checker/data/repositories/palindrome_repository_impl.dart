import 'package:palindromapp/core/errors/exceptions.dart';
import 'package:palindromapp/features/palindrome_checker/data/datasources/palindrome_remote_datasource.dart';
import 'package:palindromapp/features/palindrome_checker/domain/entities/word_input.dart';
import 'package:palindromapp/features/palindrome_checker/domain/repositories/palindrome_repository.dart';

class PalindromeRepositoryImpl implements PalindromeRepository {
  final PalindromeRemoteDataSource remoteDataSource;

  PalindromeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<bool> checkPalindrome(WordInput wordInput) async {
    try {
      return await remoteDataSource.checkPalindrome(wordInput);
    } on ServerException {
      // In this simplified version, we might return false or rethrow a custom exception
      // For now, let's return false on server exception
      return false;
    }
  }
}