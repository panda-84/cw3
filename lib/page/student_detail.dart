import 'package:cw3_3/model/student.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetail extends StatefulWidget {
  const StudentDetail({super.key});

  @override
  State<StudentDetail> createState() => _StudentDetailState();
}

class _StudentDetailState extends State<StudentDetail> {
  final _gap = const SizedBox(height: 10);

  final TextEditingController nameController = TextEditingController();

  final TextEditingController rollController = TextEditingController();

  final TextEditingController courseController = TextEditingController();

  String? city;
  bool showStudents = false;

  final List<String> cities = ['Kathmandu', 'Pokhara', 'Chitawan'];

  final List<Student> lstStudent = [];

  void addStudent() {
    if (nameController.text.trim().isEmpty ||
        rollController.text.trim().isEmpty ||
        courseController.text.trim().isEmpty ||
        city == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    final student = Student(
      fname: nameController.text.trim(),
      lname: rollController.text.trim(),
      city: city!,
    );

    setState(() {
      lstStudent.add(student);
      showStudents = true;
    });

    nameController.clear();
    rollController.clear();
    courseController.clear();

    setState(() {
      city = null;
    });
  }

  void deleteStudent(int index) {
    setState(() {
      lstStudent.removeAt(index);
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    rollController.dispose();
    courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          TextFormField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Enter Student Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),

          _gap,

          TextFormField(
            controller: rollController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Enter Roll Number',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.numbers),
            ),
          ),

          _gap,

          TextFormField(
            controller: courseController,
            decoration: const InputDecoration(
              labelText: 'Enter Course',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.school),
            ),
          ),

          _gap,

          DropdownButtonFormField<String>(
            value: city,
            items: cities.map((String cityName) {
              return DropdownMenuItem<String>(
                value: cityName,
                child: Text(cityName),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                city = value;
              });
            },
            decoration: const InputDecoration(
              labelText: 'Select City',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.location_on),
            ),
          ),

          _gap,

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: addStudent,
              child: const Text('Add Student'),
            ),
          ),

          _gap,

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  showStudents = true;
                });
              },
              child: const Text('View Students'),
            ),
          ),

          _gap,

          if (showStudents)
            Expanded(
              child: lstStudent.isEmpty
                  ? const Center(child: Text('No students available'))
                  : ListView.builder(
                      itemCount: lstStudent.length,
                      itemBuilder: (context, index) {
                        final student = lstStudent[index];

                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.person),
                            title: Text(student.fname),
                            subtitle: Text(
                              'Roll: ${student.lname}\n'
                              'Course: ${courseController.text.isEmpty ? "Saved student" : courseController.text}\n'
                              'City: ${student.city}',
                            ),
                            isThreeLine: true,
                            trailing: IconButton(
                              onPressed: () {
                                deleteStudent(index);
                              },
                              icon: const Icon(Icons.delete),
                            ),
                          ),
                        );
                      },
                    ),
            ),
        ],
      ),
    );
  }
}
