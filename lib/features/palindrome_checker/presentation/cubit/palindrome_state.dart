import 'package:equatable/equatable.dart';

class PalindromeState extends Equatable {
  final String word;
  final String resultMessage;
  final bool isEvaluated;

  const PalindromeState({
    required this.word,
    required this.resultMessage,
    required this.isEvaluated,
  });

  // Initial state
  factory PalindromeState.initial() {
    return const PalindromeState(
      word: '',
      resultMessage: 'Enter a word to check',
      isEvaluated: false,
    );
  }

  PalindromeState copyWith({
    String? word,
    String? resultMessage,
    bool? isEvaluated,
  }) {
    return PalindromeState(
      word: word ?? this.word,
      resultMessage: resultMessage ?? this.resultMessage,
      isEvaluated: isEvaluated ?? this.isEvaluated,
    );
  }

  @override
  List<Object?> get props => [word, resultMessage, isEvaluated];
}
