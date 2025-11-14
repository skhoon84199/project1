class Guide {
  final String id;
  final String title;
  final String summary;
  final String category;
  final String description;
  final List<String> checklist;
  final List<String> orgTags;

  Guide({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required this.description,
    required this.checklist,
    required this.orgTags,
  });

  factory Guide.fromMap(String id, Map<String, dynamic> data) {
    return Guide(
      id: id,
      title: data['title'] ?? '',
      summary: data['summary'] ?? '',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      checklist: List<String>.from(data['checklist'] ?? []),
      orgTags: List<String>.from(data['orgTags'] ?? []),
    );
  }
}
