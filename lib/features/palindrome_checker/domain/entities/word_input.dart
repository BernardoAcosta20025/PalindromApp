import 'package:equatable/equatable.dart';

class WordInput extends Equatable {
  final String text;

  const WordInput({required this.text});

  @override
  List<Object?> get props => [text];
}
