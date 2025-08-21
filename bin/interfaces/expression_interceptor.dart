import '../context/expression_context.dart';

abstract class ExpressionInterceptor {
  void intercept(ExpressionContext context);
}