Future<void> open(Uri u) async {
  if (await canLaunchUrl(u)) {
    // ruleid: canlaunchurl-gate
    await launchUrl(u);
  }
  // ok: canlaunchurl-gate
  await launchUrl(u, mode: LaunchMode.externalApplication);
}

WebViewController buildController() {
  return WebViewController()
    // ruleid: webview-unrestricted-javascript
    ..setJavaScriptMode(JavaScriptMode.unrestricted);
}

WebViewController buildSafeController() {
  return WebViewController()
    // ok: webview-unrestricted-javascript
    ..setJavaScriptMode(JavaScriptMode.disabled);
}

WebView widgetVersion() {
  return WebView(
    // ruleid: webview-unrestricted-javascript
    javaScriptMode: JavaScriptMode.unrestricted,
    initialUrl: 'https://example.com',
  );
}
