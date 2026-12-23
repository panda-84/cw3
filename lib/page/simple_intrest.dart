import 'package:material_ui/material_ui.dart';

class SimpleIntrest extends StatefulWidget {
  const SimpleIntrest({super.key});

  @override
  State<SimpleIntrest> createState() => _SimpleIntrestState();
}

class _SimpleIntrestState extends State<SimpleIntrest> {
  final TextEditingController principalController = TextEditingController();

  final TextEditingController rateController = TextEditingController();

  final TextEditingController timeController = TextEditingController();

  String result = '0.00';

  void calculateInterest() {
    double? principal = double.tryParse(principalController.text);

    double? rate = double.tryParse(rateController.text);

    double? time = double.tryParse(timeController.text);

    if (principal == null ||
        rate == null ||
        time == null ||
        principal < 0 ||
        rate < 0 ||
        time < 0) {
      setState(() {
        result = 'Enter valid positive numbers';
      });
      return;
    }

    double interest = (principal * rate * time) / 100;

    setState(() {
      result = interest.toStringAsFixed(2);
    });
  }

  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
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
              'Simple Interest Calculator',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            TextField(
              controller: principalController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: rateController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Interest Rate (%)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: timeController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Time (Years)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: calculateInterest,
              child: const Text('Calculate Interest'),
            ),

            const SizedBox(height: 25),

            const Text(
              'Simple Interest',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              result,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
