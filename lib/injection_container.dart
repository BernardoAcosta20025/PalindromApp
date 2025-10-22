import 'package:get_it/get_it.dart';
import 'package:palindromapp/features/palindrome_checker/data/datasources/palindrome_remote_datasource.dart';
import 'package:palindromapp/features/palindrome_checker/data/repositories/palindrome_repository_impl.dart';
import 'package:palindromapp/features/palindrome_checker/domain/repositories/palindrome_repository.dart';
import 'package:palindromapp/features/palindrome_checker/domain/usecases/check_palindrome.dart';
import 'package:palindromapp/features/palindrome_checker/domain/usecases/check_palindrome_usecase.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/cubit/palindrome_cubit.dart'; // Import PalindromeCubit

final sl = GetIt.instance; // sl is short for Service Locator

Future<void> init() async {
  // Features - Palindrome Checker
  // Cubit
  sl.registerFactory(
    () => PalindromeCubit(
      checkPalindrome: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => CheckPalindrome(sl()));
  sl.registerLazySingleton(() => CheckPalindromeUseCase());

  // Repository
  sl.registerLazySingleton<PalindromeRepository>(
    () => PalindromeRepositoryImpl(
      remoteDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<PalindromeRemoteDataSource>(
    () => PalindromeRemoteDataSourceImpl(
      checkPalindromeUseCase: sl(),
    ),
  );
}
