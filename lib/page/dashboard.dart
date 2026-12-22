
import 'package:cw3_3/page/area_of_circle.dart';
import 'package:cw3_3/page/arithmetic.dart';
import 'package:cw3_3/page/simple_intrest.dart';
import 'package:cw3_3/page/student_detail.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;

  final List<Widget> lstBottomScreen = [
    const AreaOfCircle(),
    const Arithmetic(),
    const SimpleIntrest(),
    const StudentDetail(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: true,
      ),

      body: lstBottomScreen[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Area',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Student',
          ),
        ],

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
