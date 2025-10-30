class UserProfile {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;

  UserProfile({required this.uid, required this.name, required this.email, this.photoUrl});

  Map<String,dynamic> toMap() => {'uid': uid, 'name': name, 'email': email, 'photoUrl': photoUrl};
}
