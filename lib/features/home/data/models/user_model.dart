class UserModel {
  final String name;
  final String roles;
  final String? permissions;
  final String? functionalities;
  final String? userKey;
  final String? accessToken;
  final String? authorization;

  UserModel({
    required this.name,
    required this.roles,
    this.permissions,
    this.functionalities,
    this.userKey,
    this.accessToken,
    this.authorization,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      roles: json['roles'] ?? '',
      permissions: json['permissions'],
      functionalities: json['functionalities'],
      userKey: json['userKey'],
      accessToken: json['accessToken'],
      authorization: json['authorization'],
    );
  }
}
