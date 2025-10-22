import 'package:palindromapp/features/palindrome_checker/domain/entities/palindrome_entity.dart';

class PalindromeModel extends PalindromeEntity {
  const PalindromeModel({required super.text, required super.isPalindrome});

  factory PalindromeModel.fromJson(Map<String, dynamic> json) {
    return PalindromeModel(
      text: json['text'],
      isPalindrome: json['isPalindrome'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'isPalindrome': isPalindrome,
    };
  }
}
