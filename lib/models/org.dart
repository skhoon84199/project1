class Org {
  final String id;
  final String name;
  final String phone;
  final String address;
  final List<String> tags; // '주거','일자리' 등 카테고리 태그

  Org({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.tags,
  });

  factory Org.fromMap(String id, Map<String, dynamic> data) {
    return Org(
      id: id,
      name: data['name'] ?? '',
      phone: data['phone'] ?? '',
      address: data['address'] ?? '',
      tags: List<String>.from(data['tags'] ?? []),
    );
  }
}
