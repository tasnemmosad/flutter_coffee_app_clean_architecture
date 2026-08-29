import 'package:coffee_app/core/Errors/failure.dart';
import 'package:dartz/dartz.dart';
// import 'package:meals_app/core/errors/Failure.dart';

abstract class NoParamUseCase<T> {
 Future<Either <Failure , T > > call();

}
