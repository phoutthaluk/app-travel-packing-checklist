# Travel Packing Checklist

ແອັບ **Travel Packing Checklist** ແມ່ນແອັບສຳລັບຊ່ວຍຈັດລາຍການສິ່ງຂອງກ່ອນເດີນທາງ. ຜູ້ໃຊ້ສາມາດສ້າງທຣິບ, ເພີ່ມລາຍການສິ່ງຂອງ, ແບ່ງຕາມໝວດໝູ່, ໝາຍວ່າຈັດໃສ່ກະເປົາແລ້ວ ແລະ ເບິ່ງຄວາມຄືບໜ້າໄດ້.

## 1. ແນວຄວາມຄິດຂອງແອັບ

ກ່ອນເດີນທາງ ຜູ້ໃຊ້ອາດລືມສິ່ງຂອງສຳຄັນ ເຊັ່ນ ພາສປອດ, ບັດປະຈຳຕົວ, ເສື້ອຜ້າ, ສາຍສາກ ຫຼື ຢາປະຈຳຕົວ. ແອັບນີ້ຈຶ່ງສ້າງຂຶ້ນເພື່ອໃຫ້ການກວດເຊັກສິ່ງຂອງເປັນລະບົບ ແລະ ຫຼຸດການລືມສິ່ງຂອງ.

ຫຼັກການຫຼັກຄື: **ສ້າງທຣິບ → ເພີ່ມສິ່ງຂອງ → ຈັດໝວດໝູ່ → ໝາຍວ່າຈັດແລ້ວ → ບັນທຶກຂໍ້ມູນ**.

## 2. ເປົ້າໝາຍຂອງ Project

- ຊ່ວຍວາງແຜນການຈັດກະເປົາ.
- ຊ່ວຍກວດເຊັກວ່າສິ່ງຂອງໃດຈັດແລ້ວ ຫຼື ຍັງບໍ່ໄດ້ຈັດ.
- ສະແດງເປີເຊັນຄວາມຄືບໜ້າ.
- ບັນທຶກຂໍ້ມູນໄວ້ໃນເຄື່ອງ ເພື່ອເປີດໃຊ້ງານຕໍ່ໄດ້.
- ສາມາດແນບຮູບຢືນຢັນສຳລັບສິ່ງຂອງສຳຄັນ.

## 3. ເຕັກໂນໂລຊີທີ່ໃຊ້

- **Flutter:** Framework ສຳລັບສ້າງ Mobile User Interface.
- **Dart:** Programming language ທີ່ໃຊ້ຂຽນ Flutter app.
- **Material Design:** ໃຊ້ອອກແບບປຸ່ມ, ໜ້າຈໍ, Dialog ແລະ Theme.
- **SharedPreferences:** Local storage ສຳລັບບັນທຶກ JSON.
- **Image Picker:** ເລືອກຮູບຈາກ gallery ຫຼືຖ່າຍຮູບຈາກກ້ອງ.
- **Path Provider ແລະ Path:** ຊ່ວຍຊອກຫາ folder ແລະ ຈັດການ path ຂອງຮູບ.

## 4. ໂຄງສ້າງ Folder

```text
lib/
├── main.dart
├── models/
│   ├── item_category.dart
│   ├── packing_item.dart
│   └── packing_room.dart
├── screens/
│   ├── room_list_screen.dart
│   └── room_detail_screen.dart
└── services/
    ├── preset_templates.dart
    └── storage_service.dart
```

## 5. ຫຼັກການເຮັດວຽກ

### 5.1 ຈຸດເລີ່ມຕົ້ນ

ໄຟລ໌ `main.dart` ແມ່ນ Entry point ຂອງ app. ຟັງຊັນ `main()` ເອີ້ນ `runApp()` ເພື່ອເປີດ `TravelChecklistApp`. ຈາກນັ້ນ `MaterialApp` ກຳນົດ Theme, ຊື່ app ແລະໜ້າທຳອິດເປັນ `RoomListScreen`.

### 5.2 ການສ້າງທຣິບ

`RoomListScreen` ໂຫຼດຂໍ້ມູນທຣິບຜ່ານ `StorageService.loadRooms()`. ເມື່ອກົດປຸ່ມ “ສ້າງຫ້ອງໃໝ່” ຈະເປີດ `AlertDialog` ໃຫ້ປ້ອນຊື່. ຫຼັງຈາກຢືນຢັນ ແອັບຈະສ້າງ `PackingRoom` ໃໝ່, ເພີ່ມເຂົ້າ `_rooms` ແລະເອີ້ນ `_saveData()`.

### 5.3 ການເພີ່ມລາຍການ

ເມື່ອເລືອກທຣິບ `Navigator.push()` ຈະເປີດ `RoomDetailScreen` ແລະສົ່ງ `PackingRoom` ໄປ. ຜູ້ໃຊ້ປ້ອນຊື່ສິ່ງຂອງ ແລະເລືອກ `ItemCategory`. ແອັບຈະສ້າງ `PackingItem` ແລະເພີ່ມໃສ່ `room.items`.

### 5.4 ການໝາຍວ່າຈັດແລ້ວ

`Checkbox` ເຊື່ອມກັບ `item.isPacked`. ເມື່ອຜູ້ໃຊ້ກົດ checkbox, `_toggleItem()` ຈະປ່ຽນຄ່າເປັນ `true` ຫຼື `false`, ຈາກນັ້ນ save ຂໍ້ມູນໃໝ່.

### 5.5 ການຄຳນວນຄວາມຄືບໜ້າ

ຈຳນວນທີ່ຈັດແລ້ວຖືກນັບດ້ວຍ `packedCount`. ສູດຄຳນວນແມ່ນ:

```text
progress = packed items / total items
```

ຄ່າ `progress` ຖືກສົ່ງໃຫ້ `LinearProgressIndicator` ແລະສະແດງເປັນເປີເຊັນ.

### 5.6 ການແນບຮູບ

ເມື່ອເລືອກສິ່ງຂອງສຳຄັນ ແອັບໃຊ້ `ImagePicker` ເພື່ອຖ່າຍຮູບ ຫຼືເລືອກຮູບ. ຮູບຈະຖືກຄັດລອກໄປເກັບໃນ app documents folder. ໃນ JSON ຈະເກັບພຽງ `photoPath` ບໍ່ໄດ້ເກັບຮູບໂດຍກົງ.

## 6. ຮູບແບບການເກັບຂໍ້ມູນ

Project ນີ້ບໍ່ໄດ້ໃຊ້ SQLite ຫຼື Firebase. ໃຊ້ `SharedPreferences` ເປັນ Local Storage ໂດຍເກັບເປັນ JSON String.

```text
Key: travel_packing_rooms_v2
Value: JSON String
```

ຕົວຢ່າງ:

```json
[
  {
    "id": "room_1",
    "title": "ທຣິບໄປທ່ຽວ",
    "items": [
      {
        "id": "item_1",
        "name": "ພາສປອດ",
        "category": "documents",
        "isPacked": true,
        "photoPath": null
      }
    ]
  }
]
```

`toJson()` ແປງ Model ເປັນ JSON. `jsonEncode()` ແປງເປັນ String. `SharedPreferences.setString()` ບັນທຶກ. ເວລາໂຫຼດ, `getString()`, `jsonDecode()` ແລະ `fromJson()` ຈະແປງຂໍ້ມູນກັບເປັນ Model.

## 7. User Flow

1. ເປີດ app.
2. ແອັບໂຫຼດທຣິບຈາກ Local Storage.
3. ຜູ້ໃຊ້ສ້າງທຣິບໃໝ່ ຫຼື ເລືອກທຣິບເກົ່າ.
4. ເພີ່ມລາຍການ ແລະ ເລືອກໝວດໝູ່.
5. ໝາຍ checkbox ເມື່ອຈັດຂອງແລ້ວ.
6. ແອັບຄຳນວນ ແລະ ສະແດງ progress.
7. ຂໍ້ມູນຖືກ save ໃນ SharedPreferences.

## 8. ການຕິດຕັ້ງ ແລະ Run

ຕ້ອງມີ Flutter SDK, Android Studio, Android SDK ແລະ Android device/emulator.

```bash
flutter pub get
flutter analyze
flutter run
```

## 9. ການ Build APK

Debug APK ສຳລັບທົດສອບ:

```bash
flutter build apk --debug
```

Release APK ສຳລັບນຳໄປໃຊ້:

```bash
flutter build apk --release
```

ໄຟລ໌ APK ຈະຢູ່ໃນ:

```text
travel_packing_checklist_app/app-release.apk
```

## 10. ຄຳສັບ Technical English

| ຄຳສັບ | ຄວາມໝາຍ |
|---|---|
| Widget | ສ່ວນປະກອບຂອງ User Interface |
| StatelessWidget | Widget ທີ່ບໍ່ມີ state ປ່ຽນແປງ |
| StatefulWidget | Widget ທີ່ມີ state ປ່ຽນແປງໄດ້ |
| State | ສະຖານະຂອງຂໍ້ມູນໃນໜ້າຈໍ |
| Model | ໂຄງສ້າງຂອງຂໍ້ມູນ |
| Screen | ໜ້າຈໍຂອງ app |
| Service | ຊັ້ນຈັດການ logic ຫຼື storage |
| Constructor | ຟັງຊັນສຳລັບສ້າງ object |
| Callback | ຟັງຊັນທີ່ສົ່ງໄປໃຫ້ widget ອື່ນເອີ້ນໃຊ້ |
| JSON | ຮູບແບບຂໍ້ມູນສຳລັບບັນທຶກ/ສົ່ງຂໍ້ມູນ |
| Local Storage | ບ່ອນເກັບຂໍ້ມູນຢູ່ໃນເຄື່ອງ |
| Async/Await | ການເຮັດວຽກແບບລໍຖ້າຜົນໂດຍບໍ່ຄ້າງ UI |
| Factory | Constructor ຮູບແບບພິເສດ ເຊັ່ນ fromJson |

## 11. ສະຫຼຸບ

Travel Packing Checklist ໃຊ້ໂຄງສ້າງແບບແຍກໜ້າທີ່: Models ເກັບຂໍ້ມູນ, Screens ສະແດງ UI ແລະຮັບຄຳສັ່ງ, Services ຈັດການການບັນທຶກ. ການແຍກແບບນີ້ເຮັດໃຫ້ code ອ່ານງ່າຍ, ແກ້ໄຂງ່າຍ ແລະຂະຫຍາຍ feature ໃນອະນາຄົດໄດ້.
