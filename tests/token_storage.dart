void main() async {
  final prefs = await SharedPreferences.getInstance();

  // ruleid: token-in-shared-preferences
  prefs.setString('access_token', currentToken);
  // ruleid: token-in-shared-preferences
  prefs.setString('refresh_token', currentRefreshToken);
  // ok: token-in-shared-preferences
  prefs.setString('theme_mode', 'dark');
  // ok: token-in-shared-preferences
  await secureStorage.write(key: 'access_token', value: currentToken);

  // ruleid: insecure-random-for-security-value
  final otpCode = Random().nextInt(999999).toString();
  // ruleid: insecure-random-for-security-value
  final resetToken = Random().nextInt(999999).toString();
  // ok: insecure-random-for-security-value
  final shuffleSeed = Random();
  // ok: insecure-random-for-security-value
  final secureToken = Random.secure().nextInt(999999).toString();
}
