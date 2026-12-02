/// Conditional storage stub for non-web platforms (Android, iOS, and desktop).
///
/// Provides no-op implementations of [writeWebConfig] and [readWebConfig] so
/// DatabaseHelper compiles cleanly outside browser environments.

/// No-op web storage fallback for non-web platforms.
void writeWebConfig(String key, String value) {}

/// No-op web storage reader for non-web platforms.
String? readWebConfig(String key) => null;
