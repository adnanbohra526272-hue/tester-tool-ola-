class DtcItem {
  final String code;
  final String description;
  final bool isActive;

  DtcItem({
    required this.code,
    required this.description,
    required this.isActive,
  });

  factory DtcItem.fromJson(Map<String, dynamic> json) {
    return DtcItem(
      code: json['code'] as String,
      description: json['description'] as String? ?? 'Unknown DTC',
      isActive: json['active'] as bool? ?? true,
    );
  }
}
