import '../../core/utils/json_reader.dart';

/// User account.
class Account {
  final String username;
  final String password;
  final String email;

  /// Role: >= 1 = admin, 0 = regular user.
  final int role;

  const Account({
    required this.username,
    required this.password,
    required this.email,
    required this.role,
  });

  bool get isAdmin => role >= 1;

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        username: json['username'] as String? ?? '',
        password: json['password'] as String? ?? '',
        email: json['email'] as String? ?? '',
        role: JsonReader.asInt(json['role']),
      );

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        'email': email,
        'role': role,
      };

  Account copyWith({String? username, String? password, String? email, int? role}) => Account(
        username: username ?? this.username,
        password: password ?? this.password,
        email: email ?? this.email,
        role: role ?? this.role,
      );

  @override
  bool operator ==(Object other) => other is Account && other.username == username;

  @override
  int get hashCode => username.hashCode;
}
