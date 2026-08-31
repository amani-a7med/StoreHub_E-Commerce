import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../data/model/profile_model.dart';
import '../data/repo/profile_repo_firestore.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepoFirestore _repo;

  ProfileCubit(this._repo) : super(ProfileInitial());

  Future<void> loadProfile(String uid, String email) async {
    emit(ProfileLoading());
    try {
      final profile = await _repo.getProfile(uid);
      emit(ProfileLoaded(
          profile ?? ProfileModel(uid: uid, name: '', email: email)));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> updateProfile({
    required String name,
    required String address,
    required String phone,
  }) async {
    final current = state;
    if (current is! ProfileLoaded) return;

    final updated =
        current.profile.copyWith(name: name, address: address, phone: phone);
    try {
      await _repo.updateProfile(updated);
      emit(ProfileLoaded(updated));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
