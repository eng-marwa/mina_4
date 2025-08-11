import 'package:untitled22/model/course.dart';

class MyCourses {
  final String courseStatus;
  final List<Course> courses;

  MyCourses({required this.courseStatus, required this.courses});
  @override
  String toString() {
    return 'MyCourses(courseStatus: $courseStatus, courses: $courses)';
  }
}
