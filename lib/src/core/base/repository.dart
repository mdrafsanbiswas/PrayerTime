import 'package:dio/dio.dart';

import 'failure.dart';
import 'result.dart';

abstract base class Repository {
  Future<Result<T, Failure>> asyncGuard<T>(Future<T> Function() action) async {
    try {
      final data = await action();
      return Success<T, Failure>(data: data);
    } on DioException catch (error) {
      return Error<T, Failure>(
        Failure(
          message:
              error.message ?? 'A network error occurred while loading data.',
          type: FailureType.network,
        ),
      );
    } on FormatException catch (error) {
      return Error<T, Failure>(
        Failure(message: error.message, type: FailureType.parsing),
      );
    } catch (_) {
      return Error<T, Failure>(
        const Failure(
          message: 'Something went wrong. Please try again.',
          type: FailureType.unknown,
        ),
      );
    }
  }
}
