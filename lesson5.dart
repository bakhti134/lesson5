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
  // Создаём студентов
  Student s1 = Student("Alice", 10);
  s1.averageScore = 90;

  Student s2 = Student.withScore("Bob", 11, 88);

  Student s3 = Student("Charlie", 9);
  s3.averageScore = 95;

  // Создаём курс
  Course dartCourse = Course("Dart Basics");

  // Добавляем студентов
  dartCourse.addStudent(s1);
  dartCourse.addStudent(s2);
  dartCourse.addStudent(s3);

  // Показываем студентов
  dartCourse.showStudents();

  // Количество студентов
  print("Total students in course: ${dartCourse.students.length}");
}