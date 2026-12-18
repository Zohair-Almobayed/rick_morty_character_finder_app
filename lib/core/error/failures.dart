import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final List<dynamic>? properties;

  const Failure(this.properties);
  @override
  List<Object?> get props => [properties];
}

class ServerFailure extends Failure {
  const ServerFailure(super.properties);
}

class CacheFailure extends Failure {
  const new(super.properties);
}

class StringToIntegerConversionFailure extends Failure {
  const new(super.properties);
}

class UnsignedIntegerFailure extends Failure {
  const new(super.properties);
}
