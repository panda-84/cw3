import 'package:material_ui/material_ui.dart';

class Arithmetic extends StatefulWidget {
  const Arithmetic({super.key});

  @override
  State<Arithmetic> createState() => _ArithmeticState();
}

class _ArithmeticState extends State<Arithmetic> {
  final TextEditingController num1Controller = TextEditingController();

  final TextEditingController num2Controller = TextEditingController();

  String result = '0';

  void calculate(String operation) {
    double? num1 = double.tryParse(num1Controller.text);
    double? num2 = double.tryParse(num2Controller.text);

    if (num1 == null || num2 == null) {
      setState(() {
        result = 'Please enter valid numbers';
      });
      return;
    }

    double answer = 0;

    if (operation == '+') {
      answer = num1 + num2;
    } else if (operation == '-') {
      answer = num1 - num2;
    } else if (operation == '*') {
      answer = num1 * num2;
    } else if (operation == '/') {
      if (num2 == 0) {
        setState(() {
          result = 'Cannot divide by zero';
        });
        return;
      }

      answer = num1 / num2;
    }

    setState(() {
      result = answer.toStringAsFixed(2);
    });
  }

  @override
  void dispose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              'Arithmetic Calculator',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: num1Controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Enter First Number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: num2Controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Enter Second Number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => calculate('+'),
                  child: const Text('Add +'),
                ),

                ElevatedButton(
                  onPressed: () => calculate('-'),
                  child: const Text('Subtract -'),
                ),

                ElevatedButton(
                  onPressed: () => calculate('*'),
                  child: const Text('Multiply ×'),
                ),

                ElevatedButton(
                  onPressed: () => calculate('/'),
                  child: const Text('Divide ÷'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              'Result',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              result,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
