import '../interfaces/expression_interceptor.dart';
import '../context/expression_context.dart';
class InterceptorChain {
  final List<ExpressionInterceptor> _interceptors = [];

  void addInterceptor(ExpressionInterceptor interceptor) {
    _interceptors.add(interceptor);
  }

  void execute(ExpressionContext context) {
    for (var interceptor in _interceptors) {
      interceptor.intercept(context);
    }
  }
}