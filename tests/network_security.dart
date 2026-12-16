void main() {
  final client = HttpClient();

  // ruleid: trust-all-certificates
  client.badCertificateCallback = (cert, host, port) => true;

  // ruleid: trust-all-certificates
  client.badCertificateCallback = (cert, host, port) {
    return true;
  };

  // ok: trust-all-certificates
  client.badCertificateCallback = (cert, host, port) => host == 'trusted.example.com';

  // ruleid: cleartext-http-url
  const endpoint = "http://api.example.com/v1/login";
  // ok: cleartext-http-url
  const endpointSecure = "https://api.example.com/v1/login";
  // ok: cleartext-http-url
  const devEndpoint = "http://localhost:8080/v1/login";

  // ruleid: hardcoded-ip-address-base-url
  const baseUrl = "https://203.0.113.42:8080/api";
  // ok: hardcoded-ip-address-base-url
  const prodBaseUrl = "https://api.example.com/api";
  // ok: hardcoded-ip-address-base-url
  const emulatorBaseUrl = "http://10.0.2.2:8080/api";
}
