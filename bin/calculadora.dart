// main.dart
import 'dart:io';
import 'interceptors/interceptor_chain.dart';
import 'context/expression_context.dart';
import 'interfaces/expression_interceptor.dart';

const appVersion = '0.0.2';

void main() {
  final processor = InterceptorChain()..addInterceptor(ExpressionExecute() as ExpressionInterceptor);

  print("=== Calculadora Expressões v$appVersion ===\n");

  while (true) {
    stdout.write("Digite o cálculo (ou 'exit'): ");
    final entrada = stdin.readLineSync()?.trim();

    if (entrada == null || entrada.isEmpty) {
      print("Entrada inválida.\n");
      continue;
    }

    if (entrada.toLowerCase() == 'exit') {
      print("Encerrando programa...");
      break;
    }

    final contexto = ExpressionContext(entrada);

    try {
      processor.execute(contexto);
      print("Resultado: ${contexto.expression}\n");
    } catch (erro) {
      print("Erro: $erro\n");
    }
  }
}

class ExpressionExecute implements ExpressionInterceptor {
  @override
  void intercept(ExpressionContext context) {
    final regex = RegExp(r'(\d+)([+\-*/])(\d+)');

    context.expression = context.expression.replaceAllMapped(regex, (match) {
      final a = int.parse(match[1]!);
      final op = match[2]!;
      final b = int.parse(match[3]!);

      return switch (op) {
        '+' => '${a + b}',
        '-' => '${a - b}',
        '*' => '${a * b}',
        '/' when b != 0 => '${a ~/ b}',
        '/' => throw Exception("Erro: Divisão por zero!"),
        _ => throw Exception("Operador desconhecido: $op"),
      };
    });
  }
}
