void main() {
  // ruleid: print-statement
  print("debug line");
  // ok: print-statement
  if (kDebugMode) {
    debugPrint("debug line");
  }

  // ok: http-inspector-without-debug-guard
  if (kDebugMode) {
    alice.addDioInterceptor(dio);
  }
  // ruleid: http-inspector-without-debug-guard
  alice.addDioInterceptor(dio);

  // ruleid: http-inspector-without-debug-guard
  ChuckerFlutter.init(app);
  // ok: http-inspector-without-debug-guard
  if (!kReleaseMode) {
    ChuckerFlutter.init(app);
  }

  // ruleid: http-inspector-without-debug-guard
  dio.interceptors.add(TalkerDioLogger(settings: const TalkerDioLoggerSettings()));
  // ok: http-inspector-without-debug-guard
  if (kDebugMode) {
    dio.interceptors.add(PrettyDioLogger(requestBody: true));
  }
}
