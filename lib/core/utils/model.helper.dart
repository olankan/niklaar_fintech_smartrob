/// lib/models/helpers/model_helpers.dart
T? asType<T>(dynamic value) {
  if (value == null) return null;

  if (T == String) return value.toString() as T;
  if (T == int) return int.tryParse(value.toString()) as T?;
  if (T == double) return double.tryParse(value.toString()) as T?;
  if (T == bool) return parseBool(value) as T?;
  if (T == DateTime) {
    if (value is DateTime) return value as T;
    if (value is String) return DateTime.tryParse(value) as T?;
  }

  return value as T?;
}

bool? parseBool(dynamic value) {
  if (value == null) return null;
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final v = value.toLowerCase();
    return v == "true" || v == "1" || v == "yes";
  }
  return null;
}

List<T> safeList<T>(dynamic value, T Function(Map<String, dynamic>) fromJson) {
  if (value is List) {
    return value.map((e) => fromJson(Map<String, dynamic>.from(e))).toList();
  }
  return [];
}

/// Helper to handle type mismatches safely
String? parseToString(dynamic value) {
  if (value == null) return null;
  if (value is String) return value;
  return value.toString();
}

double? parseToDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

int? parseToInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  if (value is num) return value.toInt();
  return null;
}
