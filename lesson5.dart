import 'students.dart';

class Course {
  String title;
  List<Student> students = [];

  Course(this.title);

  void addStudent(Student s) {
    students.add(s);
  }

  void showStudents() {
    print("Course: $title");
    print("Enrolled students:");
    for (var i = 0; i < students.length; i++) {
      print("${i + 1}. ${students[i].name}");
    }
  }
}

void main() {

  Student s1 = Student("Milana", 10);
  s1.averageScore = 90;

  Student s2 = Student.withScore("Yntymak", 11, 88);

  Student s3 = Student("Nursultan", 9);
  s3.averageScore = 95;

  Course dartCourse = Course("Dart Basics");

  dartCourse.addStudent(s1);
  dartCourse.addStudent(s2);
  dartCourse.addStudent(s3);

  dartCourse.showStudents();

  print("Total students in course: ${dartCourse.students.length}");
}