import '../models/item_category.dart';
import '../models/packing_item.dart';

class PresetTemplates {
  static List<PackingItem> shortTripTemplate() {
    final now = DateTime.now().millisecondsSinceEpoch;
    return [
      PackingItem(
        id: '${now}_1',
        name: 'ເສື້ອຍືດ & ຊຸດລຳລອງ (2-3 ຊຸດ)',
        category: ItemCategory.clothing,
      ),
      PackingItem(
        id: '${now}_2',
        name: 'ຊຸດຊັ້ນໃນ & ຖົງຕີນ',
        category: ItemCategory.clothing,
      ),
      PackingItem(
        id: '${now}_3',
        name: 'ສາຍສາກມືຖື & ພາວເວີແບງກ໌',
        category: ItemCategory.electronics,
      ),
      PackingItem(
        id: '${now}_4',
        name: 'ບັດປະຈຳຕົວ / ພາສປອດ / ປີ້ເດີນທາງ',
        category: ItemCategory.documents,
      ),
      PackingItem(
        id: '${now}_5',
        name: 'ແປງຖູແຂ້ວ / ຢາຖູແຂ້ວ / ເຄື່ອງໃຊ້ສ່ວນຕົວ',
        category: ItemCategory.personal,
      ),
    ];
  }
}
