import 'package:ifcam/models/attendance.dart';
import 'package:ifcam/models/schedule.dart';

class User {
  final String fullName;
  final String nim;
  final String email;
  final String phoneNum;
  final String code;
  final String password;
  final String role;
  String? profilePicture;
  List<Attendance>? attendaces;
  List<Schedule>? schedules;

  User({
    required this.fullName,
    required this.nim,
    required this.email,
    required this.phoneNum,
    required this.code,
    required this.password,
    required this.role,
    this.profilePicture,
  });

  User copyWith({
    String? fullName,
    String? nim,
    String? email,
    String? phoneNum,
    String? profilePicture,
  }) {
    return User(
      fullName: fullName ?? this.fullName,
      nim: nim ?? this.nim,
      email: email ?? this.email,
      phoneNum: phoneNum ?? this.phoneNum,
      code: code,
      password: password,
      role: role,
      profilePicture: profilePicture ?? this.profilePicture,
    );
  }
}
