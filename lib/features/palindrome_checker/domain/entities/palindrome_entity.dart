import 'package:equatable/equatable.dart';

class PalindromeEntity extends Equatable {
  final String text;
  final bool isPalindrome;

  const PalindromeEntity({required this.text, required this.isPalindrome});

  @override
  List<Object?> get props => [text, isPalindrome];
}
