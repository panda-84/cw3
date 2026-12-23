import 'package:material_ui/material_ui.dart';

class AreaOfCircle extends StatefulWidget {
  const AreaOfCircle({super.key});

  @override
  State<AreaOfCircle> createState() => _AreaOfCircleState();
}

class _AreaOfCircleState extends State<AreaOfCircle> {
  final TextEditingController radiusController = TextEditingController();

  double area = 0;

  void calculateArea() {
    double radius = double.tryParse(radiusController.text) ?? 0;

    setState(() {
      area = 3.14159 * radius * radius;
    });
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        children: [
          const Text(
            'Area of Circle',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: radiusController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Enter Radius',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: calculateArea,
            child: const Text('Calculate Area'),
          ),

          const SizedBox(height: 20),

          Text(
            'Area = ${area.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
