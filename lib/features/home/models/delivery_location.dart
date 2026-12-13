class DeliveryLocation {
  final String cityArea;
  final String street;
  final String details;

  const DeliveryLocation({
    required this.cityArea,
    this.street = '',
    this.details = '',
  });

  String get formattedSummary {
    final cleanStreet = street.trim();
    if (cleanStreet.isEmpty) return cityArea.trim();
    return '${cityArea.trim()}، $cleanStreet';
  }
}
