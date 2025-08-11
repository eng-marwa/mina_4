import 'package:untitled22/model/course.dart';
import 'package:untitled22/model/employee.dart';
import 'package:untitled22/model/my_courses.dart';

final List<Employee> employees = [
  Employee(
    name: 'Alice Smith',
    position: 'Manager',
    email: 'alice.smith@example.com',
    imageUrl: 'https://example.com/images/alice.jpg',
    department: 'Sales',
  ),
  Employee(
    name: 'Bob Johnson',
    position: 'Developer',
    phone: '555-0102',
    email: 'bob.johnson@example.com',
    department: 'IT',
  ),
  Employee(
    name: 'Carol Williams',
    position: 'Designer',
    phone: '555-0103',
    imageUrl: 'https://example.com/images/carol.jpg',
    department: 'Marketing',
  ),
  Employee(
    name: 'David Brown',
    position: 'Analyst',
    email: 'david.brown@example.com',
    department: 'Finance',
  ),
  Employee(
    name: 'Eva Davis',
    position: 'HR Specialist',
    phone: '555-0105',
    department: 'HR',
  ),
  Employee(
    name: 'Frank Miller',
    position: 'Support',
    phone: '555-0106',
    email: 'frank.miller@example.com',
    imageUrl: 'https://example.com/images/frank.jpg',
    department: 'Customer Service',
  ),
  Employee(
    name: 'Grace Wilson',
    position: 'Product Owner',
    phone: '555-0107',
    email: 'grace.wilson@example.com',
    department: 'Product',
  ),
  Employee(
    name: 'Henry Moore',
    position: 'QA Engineer',
    phone: '555-0108',
    imageUrl: 'https://example.com/images/henry.jpg',
    department: 'Quality Assurance',
  ),
  Employee(
    name: 'Ivy Taylor',
    position: 'Intern',
    email: 'ivy.taylor@example.com',
    department: 'IT',
  ),
  Employee(
    name: 'Jack Anderson',
    position: 'Consultant',
    phone: '555-0110',
    imageUrl: 'https://example.com/images/jack.jpg',
    department: 'Business',
  ),
];

final List<Course> courses = [
  Course(
    name: 'Flutter Basics',
    description: 'Introduction to Flutter framework.',
    price: 99.99,
    duration: 20,
    instructor: 'Alice Smith',
  ),
  Course(
    name: 'Advanced Dart',
    description: 'Deep dive into Dart programming.',
    price: 129.99,
    duration: 25,
    instructor: 'Bob Johnson',
  ),
  Course(
    name: 'Mobile UI Design',
    description: 'Design principles for mobile apps.',
    price: 89.99,
    duration: 15,
    instructor: 'Carol Lee',
  ),
  Course(
    name: 'State Management',
    description: 'Managing state in Flutter apps.',
    price: 109.99,
    duration: 18,
    instructor: 'David Kim',
  ),
  Course(
    name: 'RESTful APIs',
    description: 'Integrating APIs in mobile apps.',
    price: 119.99,
    duration: 22,
    instructor: 'Eva Brown',
  ),
  Course(
    name: 'Animations in Flutter',
    description: 'Creating smooth animations.',
    price: 99.99,
    duration: 16,
    instructor: 'Frank White',
  ),
  Course(
    name: 'Testing Flutter Apps',
    description: 'Unit and widget testing.',
    price: 79.99,
    duration: 12,
    instructor: 'Grace Green',
  ),
  Course(
    name: 'Firebase Integration',
    description: 'Using Firebase with Flutter.',
    price: 139.99,
    duration: 24,
    instructor: 'Henry Black',
  ),
  Course(
    name: 'Publishing Apps',
    description: 'Deploying apps to stores.',
    price: 89.99,
    duration: 14,
    instructor: 'Ivy Blue',
  ),
  Course(
    name: 'Kotlin for Android',
    description: 'Basics of Kotlin for Android devs.',
    price: 119.99,
    duration: 20,
    instructor: 'Jack Silver',
  ),
];

final List<MyCourses> myCoursesList = [
  MyCourses(
    courseStatus: 'previous',
    courses: [
      Course(
        name: 'Mobile UI Design',
        description: 'Design principles for mobile apps.',
        price: 89.99,
        duration: 15,
        instructor: 'Carol Lee',
      ),
      Course(
        name: 'State Management',
        description: 'Managing state in Flutter apps.',
        price: 109.99,
        duration: 18,
        instructor: 'David Kim',
      ),
    ],
  ),
  MyCourses(
    courseStatus: 'recent',
    courses: [
      Course(
        name: 'Flutter Basics',
        description: 'Introduction to Flutter framework.',
        price: 99.99,
        duration: 20,
        instructor: 'Alice Smith',
      ),
      Course(
        name: 'Advanced Dart',
        description: 'Deep dive into Dart programming.',
        price: 129.99,
        duration: 25,
        instructor: 'Bob Johnson',
      ),
    ],
  ),
  MyCourses(
    courseStatus: 'upcoming',
    courses: [
      Course(
        name: 'RESTful APIs',
        description: 'Integrating APIs in mobile apps.',
        price: 119.99,
        duration: 22,
        instructor: 'Eva Brown',
      ),
      Course(
        name: 'Animations in Flutter',
        description: 'Creating smooth animations.',
        price: 99.99,
        duration: 16,
        instructor: 'Frank White',
      ),
    ],
  ),
];
