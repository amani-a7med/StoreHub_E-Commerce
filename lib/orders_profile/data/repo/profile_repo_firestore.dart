import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/profile_model.dart';

/// Reads/writes the "users" collection created during registration.
class ProfileRepoFirestore {
  final _firestore = FirebaseFirestore.instance;

  Future<ProfileModel?> getProfile(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return ProfileModel.fromMap(doc.data()!);
  }

  Future<void> updateProfile(ProfileModel profile) async {
    await _firestore
        .collection('users')
        .doc(profile.uid)
        .set(profile.toMap(), SetOptions(merge: true));
  }
}
