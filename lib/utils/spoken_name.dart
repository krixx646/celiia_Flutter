/// First name used when Celia speaks to someone.
///
/// Display names can be a full name. The greeting should use the first word
/// only, and should not fall back to an email local-part, which sounds wrong
/// when spoken aloud.
String? spokenFirstName(String? displayName) {
  final trimmed = displayName?.trim() ?? '';
  if (trimmed.isEmpty) return null;
  final first = trimmed.split(RegExp(r'\s+')).first.trim();
  if (first.isEmpty) return null;
  if (first.contains('@')) return null;
  return first;
}
