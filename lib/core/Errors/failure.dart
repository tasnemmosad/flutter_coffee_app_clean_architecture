// import 'package:dio/dio.dart';

// abstract class Failure {
//   final String Message;

//   Failure({required this.Message});
// }

// class ServerFailure extends Failure {
//   factory ServerFailure.fromDioError(DioException e) {
//     switch (e.type) {
//       case DioExceptionType.connectionTimeout:
//         // return ServerFailure('Connection timeout with api server');
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.sendTimeout:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.receiveTimeout:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.badCertificate:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.badResponse:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.cancel:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.connectionError:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.unknown:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//       case DioExceptionType.transformTimeout:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//     }
//   }
// }

// class CacheFailure extends Failure {
//   CacheFailure({required super.Message});
// }

//lastttttttttttttttttttttttt
// import 'package:dio/dio.dart';

// abstract class Failure {}

// class ServerFailure extends Failure {
//   final String errorMessage;

//   ServerFailure(this.errorMessage);

//   factory ServerFailure.fromDioError(DioException e) {
//     switch (e.type) {
//       case DioExceptionType.connectionTimeout:
//         return ServerFailure('Connection timeout');

//       case DioExceptionType.sendTimeout:
//         return ServerFailure('Send timeout');

//       case DioExceptionType.receiveTimeout:
//         return ServerFailure('Receive timeout');

//       case DioExceptionType.badCertificate:
//         return ServerFailure('Bad certificate');

//       case DioExceptionType.badResponse:
//         return ServerFailure(
//           e.response?.data?.toString() ?? 'Bad response',
//         );

//       case DioExceptionType.cancel:
//         return ServerFailure('Request was cancelled');

//       case DioExceptionType.connectionError:
//         return ServerFailure('No internet connection');

//       case DioExceptionType.unknown:
//         return ServerFailure(
//           e.message ?? 'Unexpected error',
//         );
//       case DioExceptionType.transformTimeout:
//         // TODO: Handle this case.
//         throw UnimplementedError();
//     }
//   }
// }

// class CacheFailure extends Failure {
//   final String errorMessage;

//   CacheFailure(this.errorMessage);
// }
import 'package:dio/dio.dart';

abstract class Failure {
  final String message;

  Failure(this.message);

  @override
  String toString() => message;
}

class ServerFailure extends Failure {
  ServerFailure(super.message);

  factory ServerFailure.fromDioError(DioException e) {
    return ServerFailure(
      e.message ?? 'Unknown Dio error',
    );
  }
}