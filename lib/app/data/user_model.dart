class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  // Factory constructor to create a UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id']?.toString() ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    avatarUrl: json['avatarUrl'],
  );

  // Convert the object back to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'avatarUrl': avatarUrl,
  };
}

// 👇 Example usage
void main() {
  // Example JSON data (e.g., from API or database)
  Map<String, dynamic> userData = {
    'id': '001',
    'name': 'Humayon Kabir',
    'email': 'humayon@example.com',
    'avatarUrl': 'https://example.com/avatar.png',
  };

  // Create UserModel object using factory
  UserModel user = UserModel.fromJson(userData);

  // Access attributes
  print('User ID: ${user.id}');
  print('Name: ${user.name}');
  print('Email: ${user.email}');
  print('Avatar URL: ${user.avatarUrl}');
}
