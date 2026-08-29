import 'package:coffee_app/core/Errors/failure.dart';
import 'package:dartz/dartz.dart';
// import 'package:meals_app/core/errors/Failure.dart';

abstract class PramUseCase<T,Param> {
 Future<Either <Failure , T > > call(Param param);
}