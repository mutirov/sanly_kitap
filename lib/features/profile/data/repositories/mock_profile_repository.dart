class MockProfileRepository {
  Future<Map<String, dynamic>> getProfileData() async {
    await Future.delayed(const Duration(milliseconds: 500)); // mock delay
    return {
      'name': 'Serdar Turkmen',
      'email': 'serdar.turkmen@example.com',
      'subscriptionEnd': '01/11/2025',
      'avatar': 'assets/images/profile_photo.jpg',
    };
  }

  Future<bool> extendSubscription() async {
    await Future.delayed(
      const Duration(seconds: 1),
    ); // ödeme işlemi simülasyonu
    // Burada %80 başarı ile döndürürüz, geri kalan hata gibi
    final success = DateTime.now().millisecond % 5 != 0;
    return success;
  }

  Future<bool> redeemGiftCard(String code) async {
    await Future.delayed(
      const Duration(milliseconds: 800),
    ); // kod doğrulama simülasyonu
    // Örnek: doğru kod "ABC123"
    return code.trim().toUpperCase() == "ABC123";
  }
}
