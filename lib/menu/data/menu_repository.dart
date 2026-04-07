class MenuRepository {
  Future<List<String>> fetchMenu() async {
    await Future.delayed(const Duration(seconds: 2)); // имитация API

    // 🔥 можно раскомментировать для ошибки
    // throw Exception("Failed to load menu");

    return [
      "Pizza",
      "Burger",
      "Pasta",
      "Sushi",
      "Salad",
    ];
  }
}