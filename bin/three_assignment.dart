import 'dart:io';

abstract class Person {
  void displayInfo();
}

class Student extends Person {
  String _id;
  String _name;
  int _age;

  Student(this._id, this._name, this._age);

  String get id => _id;
  String get name => _name;
  int get age => _age;

  @override
  void displayInfo() {
    print("ID   : $_id");
    print("Name : $_name");
    print("Age  : $_age");
    print("----------------------------");
  }
}

//LIST
List<Student> students = [];

//ADD STUDENT
void addStudent() {
  print("\n===== Add Student =====");

  stdout.write("Enter ID: ");
  String id = stdin.readLineSync()!;

  stdout.write("Enter Name: ");
  String name = stdin.readLineSync()!;

  stdout.write("Enter Age: ");
  int age = int.parse(stdin.readLineSync()!);

  students.add(Student(id, name, age));

  print("\nStudent Added Successfully!\n");
}

//VIEW STUDENTS
void viewStudents() {
  print("\n===== Student List =====");

  if (students.isEmpty) {
    print("No students found.\n");
    return;
  }

  students.forEach((student) {
    student.displayInfo();
  });
}

//SEARCH STUDENT
void searchStudent() {
  stdout.write("\nEnter Student ID: ");
  String id = stdin.readLineSync()!;

  bool found = false;

  for (var student in students) {
    if (student.id == id) {
      print("\nStudent Found");
      student.displayInfo();
      found = true;
      break;
    }
  }

  if (!found) {
    print("Student not found.");
  }
}

//DELETE STUDENT
void deleteStudent() {
  stdout.write("\nEnter Student ID to Delete: ");
  String id = stdin.readLineSync()!;

  students.removeWhere((student) => student.id == id);

  print("Delete operation completed.");
}

void main() {
  while (true) {
    print("\n===== Student Information Manager =====");
    print("1. Add Student");
    print("2. View Students");
    print("3. Search Student");
    print("4. Delete Student");
    print("5. Exit");

    stdout.write("\nEnter Choice: ");

    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        addStudent();
        break;

      case 2:
        viewStudents();
        break;

      case 3:
        searchStudent();
        break;

      case 4:
        deleteStudent();
        break;

      case 5:
        print("\nThank You!");
        return;

      default:
        print("\nInvalid Choice!");
    }
  }
}