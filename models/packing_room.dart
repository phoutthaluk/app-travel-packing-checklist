import 'packing_item.dart';

class PackingRoom {
  final String id;
  String title;
  List<PackingItem> items;

  PackingRoom({
    required this.id,
    required this.title,
    required this.items,
  });

  int get packedCount => items.where((item) => item.isPacked).length;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'items': items.map((e) => e.toJson()).toList(),
      };

  factory PackingRoom.fromJson(Map<String, dynamic> json) => PackingRoom(
        id: json['id']?.toString() ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: json['title']?.toString() ?? 'ຫ້ອງບໍ່ມີຊື່',
        items: (json['items'] as List<dynamic>? ?? [])
            .whereType<Map<String, dynamic>>()
            .map(PackingItem.fromJson)
            .toList(),
      );
}
