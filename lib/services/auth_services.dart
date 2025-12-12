class AuthService {
  final String defaultEmail = "admin@zira.com";
  final String defaultPassword = "123456";

  Future<bool> login(String email, String password) async {
    return email == defaultEmail && password == defaultPassword;
  }
}
