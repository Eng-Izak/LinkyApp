abstract class ResponseResult<T> {
  ResponseResult();
}

class SuccessRepo<T> extends ResponseResult<T> {
  final T data;

  SuccessRepo(this.data);
}

class FailureMassage<T> extends ResponseResult<T> {
  final String message;

  FailureMassage(this.message);
}
