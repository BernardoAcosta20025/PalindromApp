import 'package:bloc/bloc.dart';
import 'package:palindromapp/features/palindrome_checker/domain/entities/word_input.dart';
import 'package:palindromapp/features/palindrome_checker/domain/usecases/check_palindrome.dart';
import 'package:palindromapp/features/palindrome_checker/presentation/cubit/palindrome_state.dart';

class PalindromeCubit extends Cubit<PalindromeState> {
  final CheckPalindrome checkPalindrome;

  PalindromeCubit({required this.checkPalindrome}) : super(PalindromeState.initial());

  void updateWord(String value) {
    emit(state.copyWith(word: value, isEvaluated: false, resultMessage: 'Enter a word to check'));
  }

  Future<void> checkWord() async {
    if (state.word.isEmpty) {
      emit(state.copyWith(resultMessage: 'Please enter a word.', isEvaluated: false));
      return;
    }

    emit(state.copyWith(isEvaluated: false, resultMessage: 'Checking...'));
    final isPalindrome = await checkPalindrome(WordInput(text: state.word));
    emit(state.copyWith(
      isEvaluated: true,
      resultMessage: isPalindrome ? '${state.word} es Palíndromo' : '${state.word} No es Palíndromo',
    ));
  }
}