import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heloderma/features/profile/data/profile_db.dart';

class ProfileCubit extends Cubit<Map<String, dynamic>> {
  final ProfileDB _db = ProfileDB.instance;

  ProfileCubit() : super({'status': 'loading'}) {
    load();
  }

  Future<void> load() async {
    emit({...state, 'status': 'loading'});
    try {
      final profile = await _db.getProfile();
      if (profile == null) {
        emit({...state, 'status': 'uninitialized'});
        return;
      }
      emit({...profile, 'status': 'ready'});
    } catch (error) {
      emit({...state, 'status': 'error', 'message': error.toString()});
    }
  }

  Future<void> setProfile(Map<String, dynamic> profile) async {
    await _db.saveProfile(profile);
    final saved = await _db.getProfile();
    emit({...(saved ?? profile), 'status': 'ready'});
  }
}
