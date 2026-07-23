import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../model/user_model.dart';

class ApiService {
  Future<UserModel> fetchUserFuture(int userId) async {

    try {
      final response = await http.get(Uri.parse('${ApiUrl.users}/$userId'));
      print("response.body: ${response.body}");

      if (response.statusCode == 200) {
        return UserModel.fromJson(jsonDecode(response.body)

        );

      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // Stream<UserModel> getSingleUserStream() async* {
  //   for (int i = 1; i <= 5; i++) {
  //     await Future.delayed(const Duration(seconds: 2));
  //     try {
  //       final user = await fetchUserFuture(i);
  //       yield user;
  //     } catch (e) {
  //       throw Exception('server Error: $e');
  //     }
  //   }
  // }

  Stream<UserModel> getSingleUserStream() {
    final ids = [1, 2, 3, 4, 5,6,7];
    return Stream.fromIterable(ids).asyncMap((id) async {
      await Future.delayed(const Duration(seconds: 1));
      return await fetchUserFuture(id);
    });
  }

  Stream<UserModel> getBroadcastUserStream() {
    return getSingleUserStream().asBroadcastStream();
  }


  // Stream<UserModel> getBroadcastUserStream() {
  //   return Stream.fromIterable([1, 2, 3, 4, 5]).asyncMap((id) async {
  //     await Future.delayed(const Duration(seconds: 1));
  //     return await fetchUserFuture(id);
  //   }).asBroadcastStream();
  // }

}
