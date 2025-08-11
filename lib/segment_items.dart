import 'package:flutter/material.dart';
import 'package:untitled22/model/my_courses.dart';

class SegmentItems extends StatelessWidget {
  const SegmentItems({super.key, required this.myCourses});

  final MyCourses myCourses;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            myCourses.courseStatus,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          ListView.separated(shrinkWrap: true,
            itemBuilder: (context, index) => ListTile(
              title: Text(myCourses.courses[index].name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(myCourses.courses[index].description),
                  SizedBox(height: 5),
                  Text(myCourses.courses[index].instructor),
                  SizedBox(height: 5),
                  Text('Duration: ${myCourses.courses[index].duration} hours'),
                ],
              ),
              trailing: SizedBox(
                width: 100,
                child: Text('\$ ${myCourses.courses[index].price}',textAlign: TextAlign.end,),
              ),
            ),
            separatorBuilder: (context, index) =>
                Divider(endIndent: 30, indent: 30, color: Colors.grey[100]),
            itemCount: myCourses.courses.length,
          ),
        ],
      ),
    );
  }
}
