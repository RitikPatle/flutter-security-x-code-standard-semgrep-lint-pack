void main() {
  // ruleid: hardcoded-cloud-api-key
  const awsKey = "AKIAABCDEFGHIJKLMNOP";
  // ok: hardcoded-cloud-api-key
  const awsKeyFromEnv = String.fromEnvironment('AWS_KEY');

  // ruleid: hardcoded-cloud-api-key
  const firebaseKey = "AIzaSyD-9tSrke72PouQMnMX-a7eZSW0jkFMBWY";
  // ok: hardcoded-cloud-api-key
  const firebaseKeyPlaceholder = "YOUR_FIREBASE_KEY_HERE";

  // ruleid: hardcoded-private-key-block
  const pem = "-----BEGIN PRIVATE KEY-----\nMIIBVgIBADANBgkqhkiG\n-----END PRIVATE KEY-----";
  // ok: hardcoded-private-key-block
  const pemLabelOnly = "paste your PEM private key path here";

  // ruleid: hardcoded-password-literal
  String password = "SuperSecret123";
  // ok: hardcoded-password-literal
  String password2 = "";
  // ok: hardcoded-password-literal
  String? password3 = readFromSecureStorage('password');
}

String? readFromSecureStorage(String key) => null;
