class User {
  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.email,
    required this.phone,
    required this.image,
  });

  final int id;
  final String firstName;
  final String lastName;
  final int age;
  final String email;
  final String phone;
  final String image;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      age: json['age'] as int,
      email: json['email'] as String,
      phone: json['phone'] as String,
      image: json['image'] as String,
    );
  }
}
