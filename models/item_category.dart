import 'package:flutter/material.dart';

enum ItemCategory {
  clothing('ເຄື່ອງນຸ່ງຫົ່ມ', Icons.checkroom),
  electronics('ອຸປະກອນເອເລັກໂຕຣນິກ', Icons.devices),
  documents('ເອກະສານສຳຄັນ', Icons.description),
  personal('ເຄື່ອງໃຊ້ສ່ວນຕົວ', Icons.spa);

  final String label;
  final IconData icon;
  const ItemCategory(this.label, this.icon);

  static ItemCategory fromString(String value) {
    return ItemCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ItemCategory.personal,
    );
  }
}
