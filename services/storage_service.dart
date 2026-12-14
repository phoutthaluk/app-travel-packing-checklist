import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/item_category.dart';
import '../models/packing_item.dart';
import '../models/packing_room.dart';

class StorageService {
  static const String _storageKey = 'travel_packing_rooms_v2';

  static Future<List<PackingRoom>> loadRooms() async {
    final prefs = await SharedPreferences.getInstance();
    final String? rawData = prefs.getString(_storageKey);

    if (rawData == null) {
      final defaultRooms = [
        PackingRoom(
          id: 'room_1',
          title: 'ຫ້ອງ 1 ທ່ຽວ',
          items: [
            PackingItem(
              id: 'item_1',
              name: 'ເສື້ອຍືດ & ໂສ້ງ',
              category: ItemCategory.clothing,
            ),
            PackingItem(
              id: 'item_2',
              name: 'ສາຍສາກມືຖື & ພາວເວີແບງກ໌',
              category: ItemCategory.electronics,
            ),
          ],
        ),
        PackingRoom(
          id: 'room_2',
          title: 'ຫ້ອງ 2 ເຮັດວຽກ',
          items: [
            PackingItem(
              id: 'item_3',
              name: 'ໂນ້ດບຸກ + ອະແດັບເຕີ',
              category: ItemCategory.electronics,
            ),
            PackingItem(
              id: 'item_4',
              name: 'ບັດປະຈຳຕົວ / ພາສປອດ',
              category: ItemCategory.documents,
            ),
          ],
        ),
      ];
      await saveRooms(defaultRooms);
      return defaultRooms;
    }

    try {
      final decoded = jsonDecode(rawData);
      if (decoded is! List) return [];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(PackingRoom.fromJson)
          .toList();
    } on FormatException {
      // A damaged preference should not prevent the app from opening.
      await prefs.remove(_storageKey);
      return loadRooms();
    }
  }

  static Future<void> saveRooms(List<PackingRoom> rooms) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(rooms.map((e) => e.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  static Future<String> savePhotoPermanently(String sourcePath) async {
    final appDir = await getApplicationDocumentsDirectory();
    final photosDir = Directory(p.join(appDir.path, 'packing_proofs'));
    if (!await photosDir.exists()) {
      await photosDir.create(recursive: true);
    }
    final fileName =
        'proof_${DateTime.now().millisecondsSinceEpoch}${p.extension(sourcePath)}';
    final savedFile =
        await File(sourcePath).copy(p.join(photosDir.path, fileName));
    return savedFile.path;
  }

  static Future<void> deletePhotoFile(String? photoPath) async {
    if (photoPath == null || photoPath.isEmpty) return;
    final file = File(photoPath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
