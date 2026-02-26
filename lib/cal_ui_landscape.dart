import 'package:flutter/material.dart';
import 'package:izen_calculator/logic.dart';

class CalculatorLandscape extends StatefulWidget {
  const CalculatorLandscape({super.key});

  @override
  State<CalculatorLandscape> createState() => _CalculatorLandscapeState();
}

class _CalculatorLandscapeState extends State<CalculatorLandscape> {
  String answer = '';
  bool isLight = true;

  List<Color> get set1 => !isLight
      ? [const Color.fromARGB(255, 59, 59, 59), Colors.white]
      : [Colors.white, Colors.black];
  List<Color> get set2 => isLight
      ? [const Color.fromARGB(255, 183, 183, 183), Colors.black]
      : [const Color.fromARGB(255, 89, 88, 88), Colors.white];
  List<Color> get set3 => isLight
      ? [const Color.fromARGB(200, 0, 105, 186), Colors.white]
      : [const Color.fromARGB(200, 0, 105, 186), Colors.black];
  List<Color> get set4 =>
      isLight ? [Colors.black, Colors.white] : [Colors.white, Colors.black];

  void _onButtonPressed(String symbol) {
    setState(() {
      if (symbol == 'clear') {
        answer = '';
      } else if (symbol == '⌫') {
        if (answer.isNotEmpty) {
          answer = answer.substring(0, answer.length - 1);
        }
      } else if (symbol == '=') {
        final String expr = _normalizeExpression(answer);
        answer = evaluateExpression(expr).toString();
      } else if (symbol == '+/-') {
        final String expr = _normalizeExpression(answer);
        answer = (evaluateExpression(expr) * -1).toString();
      } else if (symbol == 'x²') {
        final String expr = _normalizeExpression(answer);
        answer = '$answer ^2';
      } else {
        answer = '$answer$symbol';
      }
    });
  }

  String _normalizeExpression(String input) {
    return input
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('−', '-')
        .replaceAll('x²', '^2');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(200, 0, 105, 186),
        title: Text(
          'Calculator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 34,
            color: isLight ? Colors.white : Colors.black,
          ),
        ),
      ),
      backgroundColor: isLight ? Colors.white : Colors.black,
      body: Center(
        child: Container(
          color: isLight
              ? const Color.fromARGB(255, 243, 243, 243)
              : const Color.fromARGB(255, 32, 32, 32),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 10.0,
                    right: 10.0,
                    left: 10.0,
                    top: 10.0,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Button(
                                symbol: 'x²',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: 'clear',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '⌫',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: IconButton(
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size.infinite,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  backgroundColor: set3[0],
                                ),
                                onPressed: () {
                                  setState(() {
                                    isLight = !isLight;
                                  });
                                },
                                icon: Icon(
                                  isLight
                                      ? Icons.dark_mode_outlined
                                      : Icons.light_mode_outlined,
                                  size: 25,
                                  color: isLight
                                      ? Colors.black
                                      : Colors.amber[300],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Button(
                                symbol: '(',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: ')',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '^',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '÷',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Button(
                                symbol: '7',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '8',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '9',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '×',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Button(
                                symbol: '4',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '5',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '6',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '−',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Button(
                                symbol: '1',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '2',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '3',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '+',
                                color: set2,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Button(
                                symbol: '+/-',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '0',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '.',
                                color: set1,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Button(
                                symbol: '=',
                                color: set3,
                                onPressed: _onButtonPressed,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  height: double.infinity,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 2,
                      color: isLight ? Colors.black : Colors.white,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          answer,
                          style: TextStyle(
                            fontSize: 37,
                            color: isLight ? Colors.black : Colors.white,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  final String symbol;
  final List<Color> color;
  final void Function(String) onPressed;

  const Button({
    super.key,
    required this.symbol,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: ElevatedButton(
        onPressed: () {
          return onPressed(symbol);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color[0],
          foregroundColor: color[1],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: Text(
          symbol,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
