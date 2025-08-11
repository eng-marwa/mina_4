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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ListView.builder(shrinkWrap: true,
              itemCount: courses.length,
              itemBuilder: (context, index) => RadioListTile<Course>(
                value: courses[index],
                groupValue: selectedCourse,
                onChanged: (value) {
                  setState(() {
                    selectedCourse = value;
                  });
                },
                title: Text(courses[index].name),
                subtitle: Text(courses[index].description),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
