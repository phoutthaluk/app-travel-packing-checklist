import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/item_category.dart';
import '../models/packing_item.dart';
import '../models/packing_room.dart';
import '../services/preset_templates.dart';
import '../services/storage_service.dart';

class RoomDetailScreen extends StatefulWidget {
  final PackingRoom room;
  final Future<void> Function() onUpdate;

  const RoomDetailScreen({
    super.key,
    required this.room,
    required this.onUpdate,
  });

  @override
  State<RoomDetailScreen> createState() => _RoomDetailScreenState();
}

class _RoomDetailScreenState extends State<RoomDetailScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<String?> _captureOrPickProofPhoto(BuildContext context) async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text(
                'ຖ່າຍຮູບຢືນຢັນສິ່ງຂອງສຳຄັນ ("ເຮົາເອົາຂອງອັນນີ້ມານະ")',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.teal),
              title: const Text('ຖ່າຍຮູບດ້ວຍກ້ອງ'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: Colors.teal),
              title: const Text('ເລືອກຮູບຈາກຄັງຮູບພາບ'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );

    if (source == null) return null;

    final XFile? picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (picked == null) return null;

    return StorageService.savePhotoPermanently(picked.path);
  }

  void _showItemFormDialog(
      {PackingItem? existingItem, ItemCategory? initialCategory}) {
    final nameController = TextEditingController(text: existingItem?.name ?? '');
    ItemCategory selectedCategory =
        existingItem?.category ?? initialCategory ?? ItemCategory.clothing;
    bool isImportantWithPhoto = existingItem?.photoPath != null;
    String? tempPhotoPath = existingItem?.photoPath;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            existingItem == null ? 'ເພີ່ມລາຍການສິ່ງຂອງ' : 'ແກ້ໄຂລາຍການສິ່ງຂອງ',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: nameController,
                  autofocus: existingItem == null,
                  decoration: const InputDecoration(
                    labelText: 'ຊື່ສິ່ງຂອງ',
                    hintText: 'ເຊັ່ນ: ພາສປອດ, ກະແຈເຮືອນ, ຢາປະຈຳຕົວ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<ItemCategory>(
                  initialValue: selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'ໝວດໝູ່',
                    border: OutlineInputBorder(),
                  ),
                  items: ItemCategory.values.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Row(
                        children: [
                          Icon(category.icon, size: 20, color: Colors.teal),
                          const SizedBox(width: 8),
                          Text(category.label),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => selectedCategory = value);
                    }
                  },
                ),
                const SizedBox(height: 14),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'ສິ່ງຂອງສຳຄັນ (ຖ່າຍຮູບຢືນຢັນວ່ານຳມາແລ້ວ)',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'ແນບຮູບຫຼັກຖານຢືນຢັນວ່າຈັດຂອງອັນນີ້ມາແທ້',
                    style: TextStyle(fontSize: 12),
                  ),
                  value: isImportantWithPhoto,
                  onChanged: (val) async {
                    setDialogState(() {
                      isImportantWithPhoto = val;
                      if (!val) tempPhotoPath = null;
                    });
                    if (val && tempPhotoPath == null) {
                      final path = await _captureOrPickProofPhoto(context);
                      if (path != null) {
                        setDialogState(() => tempPhotoPath = path);
                      }
                    }
                  },
                ),
                if (isImportantWithPhoto) ...[
                  const SizedBox(height: 8),
                  if (tempPhotoPath != null && File(tempPhotoPath!).existsSync())
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(tempPhotoPath!),
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final path = await _captureOrPickProofPhoto(context);
                            if (path != null) {
                              setDialogState(() => tempPhotoPath = path);
                            }
                          },
                          icon: const Icon(Icons.camera_alt),
                          label: Text(
                            tempPhotoPath == null ? 'ຖ່າຍຮູບຫຼັກຖານ' : 'ປ່ຽນຮູບ',
                          ),
                        ),
                      ),
                      if (tempPhotoPath != null) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          tooltip: 'ລຶບຮູບນີ້',
                          onPressed: () {
                            setDialogState(() => tempPhotoPath = null);
                          },
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ຍົກເລີກ'),
            ),
            FilledButton(
              onPressed: () async {
                final name = nameController.text.trim();
                if (name.isEmpty) return;

                final finalPhoto = isImportantWithPhoto ? tempPhotoPath : null;
                final oldPhoto = existingItem?.photoPath;

                setState(() {
                  if (existingItem == null) {
                    widget.room.items.add(
                      PackingItem(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: name,
                        category: selectedCategory,
                        photoPath: finalPhoto,
                      ),
                    );
                  } else {
                    existingItem.name = name;
                    existingItem.category = selectedCategory;
                    existingItem.photoPath = finalPhoto;
                  }
                });

                if (oldPhoto != null && oldPhoto != finalPhoto) {
                  await StorageService.deletePhotoFile(oldPhoto);
                }

                await widget.onUpdate();
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('ຢືນຢັນ'),
            ),
          ],
        ),
      ),
    );
  }

  void _showPhotoProofModal(PackingItem item) {
    if (item.photoPath == null || !File(item.photoPath!).existsSync()) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('ຫຼັກຖານຢືນຢັນ: ${item.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.file(
                File(item.photoPath!),
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '"ເຮົາເອົາຂອງອັນນີ້ມານະ" — ຮູບຖ່າຍຢືນຢັນສິ່ງຂອງສຳຄັນ',
              style: TextStyle(fontSize: 13, color: Colors.teal),
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ປິດ'),
          ),
        ],
      ),
    );
  }

  void _toggleItem(PackingItem item, bool? value) {
    setState(() {
      item.isPacked = value ?? false;
    });
    widget.onUpdate();
  }

  void _deleteItem(PackingItem item) async {
    await StorageService.deletePhotoFile(item.photoPath);
    setState(() {
      widget.room.items.removeWhere((e) => e.id == item.id);
    });
    await widget.onUpdate();
  }

  void _loadPresetTemplate() {
    setState(() {
      widget.room.items.addAll(PresetTemplates.shortTripTemplate());
    });
    widget.onUpdate();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ໂຫຼດແມ່ແບບທຣິບ 2-3 ມື້ຮຽບຮ້ອຍແລ້ວ')),
    );
  }

  void _resetAllChecks() {
    setState(() {
      for (final item in widget.room.items) {
        item.isPacked = false;
      }
    });
    widget.onUpdate();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.room.items.length;
    final packed = widget.room.packedCount;
    final progress = total == 0 ? 0.0 : packed / total;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.room.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'template') {
                _loadPresetTemplate();
              } else if (value == 'reset') {
                _resetAllChecks();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'template',
                child: Text('ໂຫຼດແມ່ແບບທຣິບ 2-3 ມື້'),
              ),
              PopupMenuItem(
                value: 'reset',
                child: Text('ຣີເຊັດການຕິກທັງໝົດ'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.teal.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ຄວາມຄືບໜ້າການຈັດກະເປົາ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '$packed / $total ອັນ (${(progress * 100).toInt()}%)',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            ),
          ),
          Expanded(
            child: widget.room.items.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'ຫ້ອງນີ້ຍັງບໍ່ມີລາຍການສິ່ງຂອງ',
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: _loadPresetTemplate,
                          icon: const Icon(Icons.playlist_add),
                          label: const Text('ໂຫຼດແມ່ແບບເລີ່ມຕົ້ນ (ທຣິບ 2-3 ມື້)'),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.only(bottom: 84),
                    children: ItemCategory.values.map((category) {
                      final categoryItems = widget.room.items
                          .where((item) => item.category == category)
                          .toList();

                      if (categoryItems.isEmpty) {
                        return const SizedBox.shrink();
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(category.icon, color: Colors.teal, size: 20),
                                    const SizedBox(width: 8),
                                    Text(
                                      category.label,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.teal,
                                      ),
                                    ),
                                  ],
                                ),
                                TextButton.icon(
                                  onPressed: () =>
                                      _showItemFormDialog(initialCategory: category),
                                  icon: const Icon(Icons.add, size: 18),
                                  label: const Text('ເພີ່ມໃນໝວດນີ້'),
                                ),
                              ],
                            ),
                          ),
                          ...categoryItems.map((item) {
                            final hasPhoto = item.photoPath != null &&
                                File(item.photoPath!).existsSync();

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              child: ListTile(
                                leading: Checkbox(
                                  value: item.isPacked,
                                  onChanged: (val) => _toggleItem(item, val),
                                ),
                                title: Text(
                                  item.name,
                                  style: TextStyle(
                                    decoration: item.isPacked
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: item.isPacked
                                        ? Colors.grey
                                        : Colors.black87,
                                  ),
                                ),
                                subtitle: hasPhoto
                                    ? GestureDetector(
                                        onTap: () => _showPhotoProofModal(item),
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius: BorderRadius.circular(6),
                                                child: Image.file(
                                                  File(item.photoPath!),
                                                  width: 44,
                                                  height: 44,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              const Expanded(
                                                child: Text(
                                                  'ມີຮູບຢືນຢັນ "ເຮົາເອົາຂອງອັນນີ້ມານະ" (ແຕະເພື່ອເບິ່ງ)',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.teal,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    : null,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      tooltip: 'ແກ້ໄຂລາຍການ / ແນບຮູບ',
                                      onPressed: () =>
                                          _showItemFormDialog(existingItem: item),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        color: Colors.redAccent,
                                      ),
                                      tooltip: 'ລຶບລາຍການ',
                                      onPressed: () => _deleteItem(item),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showItemFormDialog(),
        icon: const Icon(Icons.add),
        label: const Text('ເພີ່ມສິ່ງຂອງ'),
      ),
    );
  }
}
