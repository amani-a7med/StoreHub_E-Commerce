class UserModel {
  final String uid;
  final String email;
  final String name;
  final String address;
  final String phone;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    this.address = '',
    this.phone = '',
  });

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'email': email,
        'name': name,
        'address': address,
        'phone': phone,
      };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
        uid: map['uid'] ?? '',
        email: map['email'] ?? '',
        name: map['name'] ?? '',
        address: map['address'] ?? '',
        phone: map['phone'] ?? '',
      );
}
