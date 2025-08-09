class UserProfile {
  final int id;
  final String name;
  final String email;
  final String vehicleNumber;
  final String role;
  final int balance;
  final String createdAt;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.vehicleNumber,
    required this.role,
    required this.balance,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      vehicleNumber: json['vehicle_number'] ?? '-',
      role: json['role'],
      balance: json['balance'],
      createdAt: json['created_at'],
    );
  }
}
