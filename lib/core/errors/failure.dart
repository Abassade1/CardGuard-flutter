sealed class Failure {
  const Failure(this.message);
  final String message;
}

class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = "Couldn't load your subscriptions. Check your connection.",
  ]);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Something went wrong on our end.']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Could not access local data.']);
}
