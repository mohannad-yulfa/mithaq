import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.role,
    required super.tenantId,
    required super.tenantName,
    required super.unitName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id']?.toString() ?? '',
        fullName: json['name'] ?? json['full_name'] ?? '',
        email: json['email'] ?? '',
        role: json['role'] ?? 'evaluator',
        tenantId: json['tenant_id']?.toString() ?? '',
        tenantName: json['tenant_name'] ?? '',
        unitName: json['unit_name'] ?? '',
      );
}
