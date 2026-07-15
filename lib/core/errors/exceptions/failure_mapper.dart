import 'network_exception.dart';
import '../failure.dart';

class FailureMapper {
  static Failure mapExceptionToFailure(NetworkException exception) {
    final message = NetworkException.getErrorMessage(exception);

    return exception.when(
      requestCancelled: () => NetworkFailure(message),
      unauthorizedRequest: (_) => NetworkFailure(message),
      badRequest: () => NetworkFailure(message),
      notFound: (_) => NetworkFailure(message),
      methodNotAllowed: () => NetworkFailure(message),
      notAcceptable: () => NetworkFailure(message),
      requestTimeout: () => NetworkFailure(message),
      sendTimeout: () => NetworkFailure(message),
      unprocessableEntity: (_) => NetworkFailure(message),
      conflict: () => NetworkFailure(message),
      internalServerError: () => NetworkFailure(message),
      notImplemented: () => NetworkFailure(message),
      serviceUnavailable: () => NetworkFailure(message),
      noInternetConnection: () => const NetworkFailure("No Internet Connection"),
      formatException: () => const CacheFailure("Data format exception"),
      unableToProcess: () => const DatabaseFailure("Unable to process"),
      defaultError: (_) => UnknownFailure(message),
      unexpectedError: () => UnknownFailure(message),
    );
  }
}
