import 'item_category.dart';

class PackingItem {
  final String id;
  String name;
  ItemCategory category;
  bool isPacked;
  String? photoPath;

  PackingItem({
    required this.id,
    required this.name,
    required this.category,
    this.isPacked = false,
    this.photoPath,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category.name,
        'isPacked': isPacked,
        'photoPath': photoPath,
      };

  factory PackingItem.fromJson(Map<String, dynamic> json) => PackingItem(
        id: json['id']?.toString() ?? DateTime.now().microsecondsSinceEpoch.toString(),
        name: json['name']?.toString() ?? 'ລາຍການບໍ່ມີຊື່',
        category: ItemCategory.fromString(json['category']?.toString() ?? ''),
        isPacked: json['isPacked'] == true,
        photoPath: json['photoPath']?.toString(),
      );
}
