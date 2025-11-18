class Student {
  String? _name;
  int? _grade;
  double? _averageScore;

  Student(String name, int grade) {
    _name = name;
    _grade = grade;
  }

  Student.withScore(String name, int grade, double averageScore) {
    _name = name;
    _grade = grade;
    this.averageScore = averageScore;
  }


  String? get name => _name;
  int? get grade => _grade;
  double? get averageScore => _averageScore;


  set averageScore(double? value) {
    if (value != null && value >= 0 && value <= 100) {
      _averageScore = value;
    } else if (value != null) {
      print("Error: score must be between 0 and 100");
    }
  }

  void displayInfo() {
    print("Name: $_name, Grade: $_grade, Average Score: $_averageScore");
  }
}