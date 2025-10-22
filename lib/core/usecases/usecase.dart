import 'package:equatable/equatable.dart';
// Removed dartz import as Either is no longer used

abstract class UseCase<Type, Params> {
  Future<Type> call(Params params); // Changed return type
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}