import '../model/user_model.dart';
import '../service/api_service.dart';

class UserController {
  final ApiService _apiService = ApiService();
  int userId = 1;
  Future<UserModel> loadFutureUser() {
    return _apiService.fetchUserFuture(3);
  }

  Stream<UserModel> loadSingleStream() {
    return _apiService.getSingleUserStream();
  }

   Stream<UserModel> loadBroadcastStream() {
    return _apiService.getBroadcastUserStream();
  }
}
