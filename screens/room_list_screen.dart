import 'package:flutter/material.dart';
import '../models/packing_room.dart';
import '../services/storage_service.dart';
import 'room_detail_screen.dart';

class RoomListScreen extends StatefulWidget {
  const RoomListScreen({super.key});

  @override
  State<RoomListScreen> createState() => _RoomListScreenState();
}

class _RoomListScreenState extends State<RoomListScreen> {
  List<PackingRoom> _rooms = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    final loaded = await StorageService.loadRooms();
    if (!mounted) return;
    setState(() {
      _rooms = loaded;
      _isLoading = false;
    });
  }

  Future<void> _saveData() async {
    await StorageService.saveRooms(_rooms);
  }

  void _showAddRoomDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ສ້າງຫ້ອງໃໝ່'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'ເຊັ່ນ: ຫ້ອງ 3 ໄປຕ່າງແຂວງ, ທຣິບທະເລ',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ຍົກເລີກ'),
          ),
          FilledButton(
            onPressed: () {
              final title = controller.text.trim();
              if (title.isNotEmpty) {
                setState(() {
                  _rooms.add(
                    PackingRoom(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: title,
                      items: [],
                    ),
                  );
                });
                _saveData();
                Navigator.pop(context);
              }
            },
            child: const Text('ສ້າງຫ້ອງ'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteRoom(PackingRoom room) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ລຶບຫ້ອງນີ້?'),
        content: Text(
          'ຕ້ອງການລຶບ "${room.title}" ລວມທັງລາຍການ ແລະ ຮູບຫຼັກຖານທັງໝົດໃນຫ້ອງນີ້ແມ່ນບໍ່?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ຍົກເລີກ'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              for (final item in room.items) {
                await StorageService.deletePhotoFile(item.photoPath);
              }
              setState(() {
                _rooms.removeWhere((r) => r.id == room.id);
              });
              await _saveData();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('ລຶບຫ້ອງ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ເຊັກລິສຕ໌ກຽມໂຕເດີນທາງ'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _rooms.isEmpty
              ? const Center(
                  child: Text(
                    'ຍັງບໍ່ມີຫ້ອງຈັດກະເປົາ\nກົດປຸ່ມ + ສ້າງຫ້ອງໃໝ່ ດ້ານລຸ່ມໄດ້ເລີຍ',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _rooms.length,
                  itemBuilder: (context, index) {
                    final room = _rooms[index];
                    final total = room.items.length;
                    final packed = room.packedCount;
                    final progress = total == 0 ? 0.0 : packed / total;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: Colors.teal.shade100,
                          child: const Icon(Icons.luggage, color: Colors.teal),
                        ),
                        title: Text(
                          room.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 6),
                            Text('ຈັດແລ້ວ $packed / $total ລາຍການ'),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: progress,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ],
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          tooltip: 'ລຶບຫ້ອງ',
                          onPressed: () => _confirmDeleteRoom(room),
                        ),
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RoomDetailScreen(
                                room: room,
                                onUpdate: _saveData,
                              ),
                            ),
                          );
                          setState(() {});
                        },
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddRoomDialog,
        icon: const Icon(Icons.add),
        label: const Text('ສ້າງຫ້ອງໃໝ່'),
      ),
    );
  }
}
