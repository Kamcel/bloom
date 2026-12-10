class LearnGuideStep {
  const LearnGuideStep({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  factory LearnGuideStep.fromJson(Map<String, dynamic> json) {
    return LearnGuideStep(
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
      };
}
