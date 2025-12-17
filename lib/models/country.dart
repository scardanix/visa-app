class Country {
  final String name;
  final String flag;
  final String description;
  final List<String> visaTypes;
  final List<String> requirements;
  final String processingTime;

  const Country({
    required this.name,
    required this.flag,
    required this.description,
    required this.visaTypes,
    required this.requirements,
    required this.processingTime,
  });
}
