
class Person {
  String id;
  String name;
  int age;
  String gender;

  Person(this.id, this.name, this.age, this.gender);
}

class Student extends Person {
  String grade;
  double score;

  Student(String id, String name, int age, String gender, this.grade, this.score)
      : super(id, name, age, gender);

  void hienThiThongTin() {
    print('Học sinh: $name | Lớp: $grade | Điểm: $score');
  }
}

class Teacher extends Person {
  String subject;
  double salary;

  Teacher(String id, String name, int age, String gender, this.subject, this.salary)
      : super(id, name, age, gender);

  void hienThiThongTin() {
    print('Giáo viên: $name | Môn: $subject | Lương: ${salary.toStringAsFixed(0)}');
  }
}

class Classroom {
  String id;
  String name;
  List<Student> students = [];
  Teacher? teacher;

  Classroom(this.id, this.name);

  void themHocSinh(Student hs) {
    students.add(hs);
    print('Đã thêm học sinh ${hs.name} vào lớp $name.');
  }

  void ganGiaoVien(Teacher gv) {
    teacher = gv;
    print('Giáo viên ${gv.name} đã nhận phụ trách lớp $name.');
  }

  void hienThiThongTinLop() {
    print('\n--- THÔNG TIN LỚP HỌC: $name ---');
    if (teacher != null) {
      print('Giáo viên chủ nhiệm: ${teacher!.name}');
    } else {
      print('Chưa có giáo viên chủ nhiệm.');
    }
    print('Danh sách học sinh:');
    for (var sp in students) {
      sp.hienThiThongTin();
    }
    print('------------------------------');
  }
}

void main() {
  Teacher gv1 = Teacher('GV01', 'Nguyễn Văn A', 35, 'Nam', 'Toán', 15000000);
  
  Student hs1 = Student('HS01', 'Trần Thị B', 15, 'Nữ', '10A1', 8.5);
  Student hs2 = Student('HS02', 'Lê Văn C', 15, 'Nam', '10A1', 7.2);

  Classroom lop10A1 = Classroom('L01', '10A1');

  lop10A1.ganGiaoVien(gv1);
  lop10A1.themHocSinh(hs1);
  lop10A1.themHocSinh(hs2);

  lop10A1.hienThiThongTinLop();

  double tongDiem = 0;
  for (var hs in lop10A1.students) {
    tongDiem += hs.score;
  }
  print('=> Điểm trung bình cả lớp: ${(tongDiem / lop10A1.students.length).toStringAsFixed(2)}');
}