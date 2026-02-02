import 'dart:math';

int prec(String c) {
  if (c == '^') {
    return 3;
  } else if (c == '/' || c == '*') {
    return 2;
  } else if (c == '+' || c == '-') {
    return 1;
  } else {
    return -1;
  }
}

bool isRightAssociative(String c) {
  return c == '^';
}

String infixToPostfix(String s) {
  final List<String> stack = [];
  final StringBuffer res = StringBuffer();
  int i = 0;

  while (i < s.length) {
    final String c = s[i];
    if (c == ' ') {
      i++;
      continue;
    }
    if (c.codeUnitAt(0) >= 48 && c.codeUnitAt(0) <= 57 ||
        c.codeUnitAt(0) >= 65 && c.codeUnitAt(0) <= 90) {
      while (i < s.length) {
        final String ch = s[i];
        final int code = ch.codeUnitAt(0);
        if ((code >= 48 && code <= 57) ||
            (code >= 97 && code <= 122) ||
            (code >= 65 && code <= 90) ||
            ch == '.') {
          res.write(ch);
          i++;
        } else {
          break;
        }
      }
      res.write(' ');
      continue;
    }

    if (c == '(') {
      stack.add(c);
    } else if (c == ')') {
      while (stack.isNotEmpty && stack.last != '(') {
        res.write(stack.removeLast());
        res.write(' ');
      }
      if (stack.isNotEmpty) {
        stack.removeLast();
      }
    } else {
      final int precC = prec(c);
      while (stack.isNotEmpty && stack.last != '(') {
        final String top = stack.last;
        if (prec(top) > precC ||
            (prec(top) == precC && !isRightAssociative(c))) {
          res.write(stack.removeLast());
          res.write(' ');
        } else {
          break;
        }
      }
      stack.add(c);
    }
    i++;
  }

  while (stack.isNotEmpty) {
    res.write(stack.removeLast());
    res.write(' ');
  }

  return res.toString().trim();
}

double evaluatePostfix(String exp) {
  final List<double> stack = [];
  final List<String> tokens = exp.split(' ');

  for (String token in tokens) {
    if (double.tryParse(token) != null) {
      stack.add(double.parse(token));
    } else {
      if (stack.length < 2) {
        throw Exception('Invalid postfix expression');
      }
      double val1 = stack.removeLast();
      double val2 = stack.removeLast();

      switch (token) {
        case '+':
          stack.add(val2 + val1);
          break;
        case '-':
          stack.add(val2 - val1);
          break;
        case '*':
          stack.add(val2 * val1);
          break;
        case '/':
          if (val1 == 0) {
            throw Exception('Division by zero');
          }
          stack.add(val2 / val1);
          break;
        case '^':
          stack.add(pow(val2, val1).toDouble());
          break;
        default:
          throw Exception('Unknown operator: $token');
      }
    }
  }
  if (stack.length != 1) {
    throw Exception('Invalid postfix expression');
  }
  return stack.removeLast();
}

double evaluateExpression(String exp) {
  final String postfix = infixToPostfix(exp);
  return evaluatePostfix(postfix);
}
