Widget build(BuildContext context) {
  // ruleid: bang-on-response-data
  final payload = response.data!;
  // ok: bang-on-response-data
  final payload2 = response.data;

  // ruleid: bang-on-response-data
  final count = json['count']!;
  // ok: bang-on-response-data
  final knownLocal = localValue!;

  // ruleid: hardcoded-color-hex
  final boxColor = Color(0xFF112233);
  // ok: hardcoded-color-hex
  final themeColor = Theme.of(context).colorScheme.primary;

  // ruleid: hardcoded-color-name
  final textColor = Colors.red;
  // ok: hardcoded-color-name
  final textColor2 = Theme.of(context).colorScheme.onSurface;

  return Container();
}
