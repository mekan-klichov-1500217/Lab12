String capitalizeNameSafe(String? name) {
  final safe = name ?? 'Unknown';
  return safe.toUpperCase();
}

String? capitalizeNameNullable(String? name) {
  if (name == null) return null;
  return name.toUpperCase();
}
