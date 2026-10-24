class Guide {
  final String id;
  final String title;
  final String category;
  final String description;
  final String icon;
  final String color;
  final String duration;
  final List<String> steps;

  const Guide({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.icon,
    required this.color,
    required this.duration,
    required this.steps,
  });

  factory Guide.fromJson(Map<String, dynamic> json) => Guide(
    id: json['id'] as String,
    title: json['title'] as String,
    category: json['category'] as String,
    description: json['description'] as String,
    icon: json['icon'] as String,
    color: json['color'] as String,
    duration: json['duration'] as String,
    steps: List<String>.from(json['steps'] as List),
  );
}
