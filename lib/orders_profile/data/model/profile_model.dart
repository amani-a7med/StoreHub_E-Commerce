class ProfileModel {
  final String uid;
  final String name;
  final String email;
  final String address;
  final String phone;

  ProfileModel({
    required this.uid,
    required this.name,
    required this.email,
    this.address = '',
    this.phone = '',
  });

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'name': name,
        'email': email,
        'address': address,
        'phone': phone,
      };

  factory ProfileModel.fromMap(Map<String, dynamic> map) => ProfileModel(
        uid: map['uid'] ?? '',
        name: map['name'] ?? '',
        email: map['email'] ?? '',
        address: map['address'] ?? '',
        phone: map['phone'] ?? '',
      );

  ProfileModel copyWith({String? name, String? address, String? phone}) =>
      ProfileModel(
        uid: uid,
        name: name ?? this.name,
        email: email,
        address: address ?? this.address,
        phone: phone ?? this.phone,
      );
}
