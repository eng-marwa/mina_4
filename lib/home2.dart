import 'package:flutter/material.dart';
import 'package:untitled22/constants.dart';
import 'package:untitled22/model/course.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Course? selectedCourse;
  final List<String> columns = [
    'Name',
    'Instructor',
    'Duration',
    'Price',
    '',
    '',
  ];
  Set<Course> selectedCourses = {};
  double totalPrice = 0.0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _instructorController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _instructorController.dispose();
    _durationController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Select Courses',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              DropdownButton<Course>(
                isExpanded: true,
                iconSize: 30,
                value: selectedCourse,
                items: courses
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.name, style: TextStyle(fontSize: 16)),
                            Text(
                              '${e.price} \$',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCourse = value;
                  });
                  selectedCourses.add(value!);
                  totalPrice += value.price;
                },
              ),
              SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: columns
                      .map((e) => DataColumn(label: Text(e)))
                      .toList(),
                  rows: selectedCourses
                      .map(
                        (e) => DataRow(
                          cells: [
                            DataCell(
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    e.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Text(
                                    e.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            DataCell(Text(e.instructor)),
                            DataCell(Text('${e.duration}')),
                            DataCell(Text('${e.price}')),
                            DataCell(
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    selectedCourses.remove(e);
                                  });
                                  totalPrice -= e.price;
                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                            ),
                            DataCell(
                              IconButton(
                                onPressed: () => _showEditBottomSheet(e),
                                icon: Icon(Icons.edit, color: Colors.blue),
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
              // SizedBox(height: 16),
              // Divider(color: Colors.grey[200], indent: 30, endIndent: 30),
              // SizedBox(height: 16),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border.symmetric(
            horizontal: BorderSide(color: Colors.grey.shade200),
          ),
          color: Colors.grey[50],
        ),
        child: Padding(
          padding: EdgeInsets.only(bottom: 22, left: 16, right: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Courses: ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text('${selectedCourses.length}'),
                ],
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total : ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text('${totalPrice.toStringAsFixed(2)} \$'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditBottomSheet(Course course) {
    _nameController.text = course.name;
    _instructorController.text = course.instructor;
    _durationController.text = course.duration.toString();
    _priceController.text = course.price.toString();
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Edit Course',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(hintText: 'Name'),
                controller: _nameController,
              ),
              TextFormField(
                decoration: InputDecoration(hintText: 'Instructor'),
                controller: _instructorController,
              ),
              TextFormField(
                decoration: InputDecoration(hintText: 'Duration'),
                controller: _durationController,
              ),
              TextFormField(
                decoration: InputDecoration(hintText: 'Price'),
                controller: _priceController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // Handle save logic here
                  setState(() {
                    selectedCourses.remove(course);
                   Course updatedCourse = course.copyWith(
                      name: _nameController.text,
                      instructor: _instructorController.text,
                      duration:
                          int.tryParse(_durationController.text) ??
                          course.duration,
                      price:
                          double.tryParse(_priceController.text) ??
                          course.price,
                    );
                    selectedCourses.add(updatedCourse);
                  });

                  Navigator.pop(context);
                },
                child: Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
 // ElevatedButton(
                      //   onPressed: () {
                      //     setState(() {
                      //       selectedCourses.clear();
                      //       selectedCourse = null;
                      //     });
                      //   },
                      //   child: Text('Clear Selection'),
                      // ),
 */
