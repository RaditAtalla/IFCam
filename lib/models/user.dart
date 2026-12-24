import 'package:ifcam/models/attendance.dart';
import 'package:ifcam/models/schedule.dart';

class User {
  final String fullName;
  final String nim;
  final String email;
  final String phoneNum;
  final String code;
  final String password;
  final String profilePicture;
  final String role;
  List<Attendance>? attendaces;
  List<Schedule>? schedules;

  User({
    required this.fullName,
    required this.nim,
    required this.email,
    required this.phoneNum,
    required this.code,
    required this.password,
    required this.profilePicture,
    required this.role,
  });
}
