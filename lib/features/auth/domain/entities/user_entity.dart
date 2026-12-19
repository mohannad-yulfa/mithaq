class UserEntity {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String tenantId;
  final String tenantName;
  final String unitName;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.tenantId,
    required this.tenantName,
    required this.unitName,
  });

  UserEntity copyWith({String? role}) => UserEntity(
        id: id,
        fullName: fullName,
        email: email,
        role: role ?? this.role,
        tenantId: tenantId,
        tenantName: tenantName,
        unitName: unitName,
      );
}
