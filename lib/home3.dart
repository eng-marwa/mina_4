import 'package:flutter/material.dart';
import 'package:untitled22/constants.dart';
import 'package:untitled22/model/my_courses.dart';
import 'package:untitled22/segment_items.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Set<MyCourses> selected = {myCoursesList[1]};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SegmentedButton<MyCourses>(
                emptySelectionAllowed: true,
                segments: myCoursesList
                    .map(
                      (e) => ButtonSegment<MyCourses>(
                        value: e,
                        label: Text(e.courseStatus),
                      ),
                    )
                    .toList(),
                selected: selected,
                onSelectionChanged: (Set<MyCourses> values) {
                  setState(() {
                    selected = values;
                  });
                  print(selected);
                },
              ),
              Expanded(child: SegmentItems(
                myCourses: selected.first,
              )),
            ],
          ),
        ),
      ),
    );
  }
}
