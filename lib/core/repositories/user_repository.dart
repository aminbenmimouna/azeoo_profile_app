import 'package:azeoo_profile_app/core/api/api_service.dart';
import 'package:azeoo_profile_app/core/storage/local_storage.dart';
import 'package:azeoo_profile_app/core/models/user_model.dart';

class UserRepository {
  final ApiService apiService;
  final LocalStorage localStorage;

  UserRepository({required this.apiService, required this.localStorage});

  Future<UserModel> fetchUser(int userId) async {
    try {
      final raw = await apiService.getMe(userId: userId.toString());

      final data = raw['data'] ?? raw;
      final user = UserModel.fromMap(data as Map<String, dynamic>);

      await localStorage.cacheUser(user);

      return user;
    } catch (e) {
      // si erreur réseauw essayer cache
      final cached = await localStorage.readCachedUser(userId);
      if (cached != null) return cached;
      rethrow;
    }
  }

  Future<void> saveUserId(int id) => localStorage.saveUserId(id);
  Future<int?> readSavedUserId() => localStorage.readUserId();
}
