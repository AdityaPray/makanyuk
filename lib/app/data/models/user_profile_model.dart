class UserProfileModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String role; // 'admin' | 'customer'
  final String address;
  final String? avatarUrl;

  const UserProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone = '',
    this.role = 'customer',
    this.address = '',
    this.avatarUrl,
  });

  bool get isAdmin => role == 'admin';

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      id: map['id'] as String,
      fullName: map['full_name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      role: map['role'] as String? ?? 'customer',
      address: map['address'] as String? ?? '',
      avatarUrl: map['avatar_url'] as String?,
    );
  }
}
