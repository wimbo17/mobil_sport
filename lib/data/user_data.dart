class UserData {
  static List<Map<String, String>> users = [
    {
      "username": "admin",
      "password": "123",
    }
  ];

  static void addUser(String username, String password) {
    users.add({
      "username": username,
      "password": password,
    });
  }

  static bool validateLogin(String username, String password) {
    for (var user in users) {
      if (user["username"] == username &&
          user["password"] == password) {
        return true;
      }
    }
    return false;
  }
}